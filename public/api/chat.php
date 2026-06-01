<?php
/**
 * AI Chatbot API Endpoint
 * Handles chat requests and integrates with free AI service
 */

header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: POST');
header('Access-Control-Allow-Headers: Content-Type');

require_once __DIR__ . '/../../config.php';
require_once __DIR__ . '/../../src/helpers/Database.php';

if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

// Handle preflight requests
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit();
}

// Only allow POST requests
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    http_response_code(405);
    echo json_encode(['error' => 'Method not allowed']);
    exit();
}

// Get request data
$input = json_decode(file_get_contents('php://input'), true);

if (!isset($input['message']) || empty(trim($input['message']))) {
    http_response_code(400);
    echo json_encode(['error' => 'Message is required']);
    exit();
}

$userMessage = trim($input['message']);
$conversationHistory = $input['history'] ?? [];

// AI Service Configuration
// Using Hugging Face's free Inference API
$aiConfig = [
    'provider' => 'huggingface', // Options: huggingface, cohere, together
    'model' => Config::AI_MODEL ?? 'microsoft/DialoGPT-medium',
    'api_url' => 'https://api-inference.huggingface.co/models/' . (Config::AI_MODEL ?? 'microsoft/DialoGPT-medium'),
    'api_key' => Config::HUGGINGFACE_API_KEY ?? '', // Optional, but recommended for better rate limits
    'fallback' => Config::AI_FALLBACK_ENABLED ?? true // Use rule-based fallback if API fails
];

/**
 * Call Hugging Face API
 */
function callHuggingFaceAPI($message, $config) {
    $url = $config['api_url'];
    
    $data = [
        'inputs' => $message,
        'parameters' => [
            'max_length' => 200,
            'temperature' => 0.7,
            'top_p' => 0.9,
            'do_sample' => true
        ]
    ];
    
    $headers = [
        'Content-Type: application/json',
    ];
    
    if (!empty($config['api_key'])) {
        $headers[] = 'Authorization: Bearer ' . $config['api_key'];
    }
    
    $ch = curl_init($url);
    curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
    curl_setopt($ch, CURLOPT_POST, true);
    curl_setopt($ch, CURLOPT_POSTFIELDS, json_encode($data));
    curl_setopt($ch, CURLOPT_HTTPHEADER, $headers);
    curl_setopt($ch, CURLOPT_TIMEOUT, 30);
    curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, false);
    
    $response = curl_exec($ch);
    $httpCode = curl_getinfo($ch, CURLINFO_HTTP_CODE);
    $error = curl_error($ch);
    curl_close($ch);
    
    if ($error) {
        error_log("Hugging Face API Error: " . $error);
        return null;
    }
    
    if ($httpCode !== 200) {
        error_log("Hugging Face API HTTP Code: " . $httpCode . " Response: " . $response);
        return null;
    }
    
    $result = json_decode($response, true);
    
    if (isset($result[0]['generated_text'])) {
        return $result[0]['generated_text'];
    }
    
    return null;
}

function normalizeWeightToKg($value, $unit = 'kg') {
    $weight = (float) $value;
    $unit = strtolower((string) $unit);

    if (in_array($unit, ['lb', 'lbs', 'pound', 'pounds'], true)) {
        $weight = $weight * 0.45359237;
    }

    return round($weight, 2);
}

function normalizeHeightToCm($value, $unit = 'cm') {
    $height = (float) $value;
    $unit = strtolower((string) $unit);

    if (in_array($unit, ['m', 'meter', 'meters'], true)) {
        $height = $height * 100;
    }

    if (in_array($unit, ['in', 'inch', 'inches'], true)) {
        $height = $height * 2.54;
    }

    return round($height, 2);
}

function extractBmiDetails($message) {
    $details = [
        'weight_kg' => null,
        'height_cm' => null,
    ];

    if (preg_match('/\bweight\b[^0-9]*([0-9]+(?:\.[0-9]+)?)\s*(kg|kgs|kilogram|kilograms|lb|lbs|pound|pounds)?/i', $message, $matches)) {
        $weightUnit = $matches[2] ?? 'kg';
        $details['weight_kg'] = normalizeWeightToKg($matches[1], $weightUnit);
    } elseif (preg_match('/\b([0-9]+(?:\.[0-9]+)?)\s*(kg|kgs|kilogram|kilograms|lb|lbs|pound|pounds)\b/i', $message, $matches)) {
        $details['weight_kg'] = normalizeWeightToKg($matches[1], $matches[2]);
    }

    if (preg_match('/\bheight\b[^0-9]*([0-9]+(?:\.[0-9]+)?)\s*(cm|m|meter|meters|in|inch|inches)?/i', $message, $matches)) {
        $heightUnit = $matches[2] ?? 'cm';
        $details['height_cm'] = normalizeHeightToCm($matches[1], $heightUnit);
    } elseif (preg_match('/\b([0-9]+(?:\.[0-9]+)?)\s*(cm|m|meter|meters|in|inch|inches)\b/i', $message, $matches)) {
        $details['height_cm'] = normalizeHeightToCm($matches[1], $matches[2]);
    }

    if ($details['height_cm'] === null && preg_match('/\b(?:height\b[^0-9]*)?(\d+)\s*(?:ft|feet|foot|\')\s*(\d{1,2})?\s*(?:in|inch|inches|\")?/i', $message, $matches)) {
        $feet = (int) $matches[1];
        $inches = isset($matches[2]) ? (int) $matches[2] : 0;
        $details['height_cm'] = round((($feet * 12) + $inches) * 2.54, 2);
    }

    if (($details['weight_kg'] === null || $details['height_cm'] === null)
        && preg_match('/\b([0-9]+(?:\.[0-9]+)?)\s*(kg|kgs)\b.*?\b([0-9]+(?:\.[0-9]+)?)\s*(cm|m|meter|meters)\b/i', $message, $matches)) {
        if ($details['weight_kg'] === null) {
            $details['weight_kg'] = normalizeWeightToKg($matches[1], $matches[2]);
        }
        if ($details['height_cm'] === null) {
            $details['height_cm'] = normalizeHeightToCm($matches[3], $matches[4]);
        }
    }

    return $details;
}

function bmiCategory($bmi) {
    if ($bmi < 18.5) {
        return 'Underweight';
    }
    if ($bmi < 25) {
        return 'Normal weight';
    }
    if ($bmi < 30) {
        return 'Overweight';
    }
    return 'Obese';
}

function saveBmiRecord($userId, $weightKg, $heightCm, $bmi, $category, $rawInput) {
    try {
        $database = new Database();
        $db = $database->connect();

        $stmt = $db->prepare(
            'INSERT INTO bmi_records (user_id, weight_kg, height_cm, bmi_value, bmi_category, raw_input) VALUES (?, ?, ?, ?, ?, ?)'
        );

        $stmt->execute([
            $userId,
            $weightKg,
            $heightCm,
            $bmi,
            $category,
            $rawInput,
        ]);

        return true;
    } catch (Exception $e) {
        error_log('BMI record save failed: ' . $e->getMessage());
        return false;
    }
}

function handleBmiConversation($message) {
    if (!isset($_SESSION['chatbot_bmi_state'])) {
        $_SESSION['chatbot_bmi_state'] = [
            'step' => null,
            'weight_kg' => null,
            'height_cm' => null,
        ];
    }

    $state = $_SESSION['chatbot_bmi_state'];
    if (!isset($state['step'])) {
        $state['step'] = null;
    }

    $isBmiIntent = preg_match('/\b(bmi|body mass index)\b/i', $message) === 1;
    $extracted = extractBmiDetails($message);

    if (
        $state['step'] === null
        && !$isBmiIntent
        && $extracted['weight_kg'] === null
        && $extracted['height_cm'] === null
    ) {
        return null;
    }

    if ($isBmiIntent && $state['step'] === null) {
        $_SESSION['chatbot_bmi_state'] = [
            'step' => 'await_weight',
            'weight_kg' => null,
            'height_cm' => null,
        ];

        return 'Sure — I can calculate your BMI. First, please provide your weight (e.g., 70 kg).';
    }

    $weightKg = $state['weight_kg'];
    $heightCm = $state['height_cm'];

    if ($state['step'] === 'await_weight') {
        if ($extracted['weight_kg'] === null) {
            if ($extracted['height_cm'] !== null) {
                return 'Please provide your weight first (for example: 70 kg).';
            }
            return 'Please share your weight first (for example: 70 kg).';
        }

        $weightKg = $extracted['weight_kg'];

        if ($weightKg < 20 || $weightKg > 400) {
            return 'Please provide a valid weight between 20 kg and 400 kg.';
        }

        $_SESSION['chatbot_bmi_state'] = [
            'step' => 'await_height',
            'weight_kg' => $weightKg,
            'height_cm' => null,
        ];

        return "Got it. Your weight is {$weightKg} kg. Now please provide your height (e.g., 175 cm or 5'9).";
    }

    if ($state['step'] === 'await_height') {
        if ($extracted['height_cm'] === null) {
            return 'Please provide your height now (for example: 175 cm or 5\'9).';
        }

        $heightCm = $extracted['height_cm'];

        if ($heightCm < 90 || $heightCm > 250) {
            return 'Please provide a valid height between 90 cm and 250 cm.';
        }
    } elseif ($state['step'] === null && $extracted['weight_kg'] !== null && $extracted['height_cm'] !== null) {
        // If user provides both values without explicitly starting BMI flow.
        $weightKg = $extracted['weight_kg'];
        $heightCm = $extracted['height_cm'];
    } else {
        return null;
    }

    if ($weightKg < 20 || $weightKg > 400) {
        return 'Please provide a valid weight between 20 kg and 400 kg.';
    }

    if ($heightCm < 90 || $heightCm > 250) {
        return 'Please provide a valid height between 90 cm and 250 cm.';
    }

    $heightM = $heightCm / 100;
    $bmi = round($weightKg / ($heightM * $heightM), 2);
    $category = bmiCategory($bmi);
    $userId = isset($_SESSION['user_id']) ? (int) $_SESSION['user_id'] : null;
    $isSaved = saveBmiRecord($userId, $weightKg, $heightCm, $bmi, $category, $message);

    $_SESSION['chatbot_bmi_state'] = [
        'step' => null,
        'weight_kg' => null,
        'height_cm' => null,
    ];

    $saveLine = $isSaved
        ? "\n\n✅ I have saved this BMI entry to your records."
        : "\n\n⚠️ I calculated your BMI, but I could not save the record right now.";

    // Recommendations based on BMI category
    $recommendation = '';
    switch ($category) {
        case 'Underweight':
            $recommendation = "\n\n🔎 Recommendation: You are underweight. Consider increasing your calorie intake with healthy, nutrient-rich foods. Consult a healthcare provider or nutritionist for a personalized plan. Include strength training to build muscle mass.";
            break;
        case 'Normal weight':
            $recommendation = "\n\n🎉 Recommendation: You are in the normal weight range. Maintain your healthy lifestyle with balanced nutrition and regular physical activity. Keep up the good work!";
            break;
        case 'Overweight':
            $recommendation = "\n\n⚠️ Recommendation: You are overweight. Focus on a balanced diet, reduce processed foods and sugary drinks, and increase your physical activity. Aim for at least 150 minutes of moderate exercise per week. Consider consulting a healthcare provider for guidance.";
            break;
        case 'Obese':
            $recommendation = "\n\n🚨 Recommendation: Your BMI is in the obese range. It's important to take action for your health. Adopt a healthy eating plan, increase daily activity, and seek support from a healthcare professional. Small, consistent changes can make a big difference.";
            break;
    }

    return "Your BMI is {$bmi}.\nCategory: {$category}.\n(Weight: {$weightKg} kg, Height: {$heightCm} cm){$saveLine}{$recommendation}";
}

/**
 * Fallback rule-based responses
 */
function getRuleBasedResponse($message) {
    $message = strtolower($message);
    
    // Health-related queries
    $healthPatterns = [
        '/\b(hello|hi|hey|greetings)\b/i' => "Hello! 👋 I'm your Health Assistant. I can help you with health tips, wellness advice, and information about using this platform. What would you like to know?",
        
        '/\b(how are you|how do you do)\b/i' => "I'm doing great, thank you for asking! 😊 I'm here to help you with health and wellness questions. How can I assist you today?",
        
        '/\b(exercise|workout|fitness|gym)\b/i' => "Regular exercise is crucial for maintaining good health! 💪\n\nHere are some tips:\n• Aim for at least 150 minutes of moderate activity per week\n• Include both cardio and strength training\n• Start slow and gradually increase intensity\n• Stay consistent with your routine\n• Don't forget to warm up and cool down\n\nWould you like specific exercise recommendations?",
        
        '/\b(diet|nutrition|food|eating|meal)\b/i' => "Nutrition is fundamental to good health! 🥗\n\nKey principles:\n• Eat a variety of colorful fruits and vegetables\n• Choose whole grains over refined grains\n• Include lean proteins (fish, poultry, legumes)\n• Limit processed foods and added sugars\n• Stay hydrated with water\n• Practice portion control\n\nWould you like specific dietary advice?",
        
        '/\b(sleep|rest|insomnia|tired)\b/i' => "Good sleep is essential for health! 😴\n\nSleep hygiene tips:\n• Aim for 7-9 hours per night\n• Maintain a consistent sleep schedule\n• Create a relaxing bedtime routine\n• Keep your bedroom cool, dark, and quiet\n• Avoid screens 1 hour before bed\n• Limit caffeine after 2 PM\n\nAre you experiencing specific sleep issues?",
        
        '/\b(stress|anxiety|worried|mental health|depression)\b/i' => "Mental health is just as important as physical health! 🧠💚\n\nStress management strategies:\n• Practice deep breathing or meditation\n• Exercise regularly\n• Connect with friends and family\n• Set realistic goals and priorities\n• Take breaks when needed\n• Consider professional help if needed\n\nRemember: It's okay to ask for help. Would you like more information?",
        
        '/\b(water|hydration|drink)\b/i' => "Staying hydrated is vital! 💧\n\nHydration tips:\n• Drink 8-10 glasses of water daily\n• Drink more during exercise or hot weather\n• Start your day with water\n• Carry a reusable water bottle\n• Eat water-rich foods (fruits, vegetables)\n\nSigns of dehydration: dark urine, dry mouth, fatigue, dizziness",
        
        '/\b(weight|lose weight|gain weight|obesity)\b/i' => "Healthy weight management is a journey! ⚖️\n\nKey principles:\n• Focus on sustainable lifestyle changes\n• Eat balanced, nutritious meals\n• Exercise regularly (cardio + strength)\n• Get adequate sleep\n• Manage stress\n• Track your progress\n• Be patient and consistent\n\nWould you like personalized guidance?",
        
        '/\b(habit|habits|tracking|track)\b/i' => "Great question about habits! 📊\n\nOur platform helps you:\n• Create and track daily habits\n• Submit proof of completion\n• Earn points and rewards\n• Get verified by healthcare professionals\n• Stay motivated with streaks\n\nYou can manage your habits from the dashboard. Need help getting started?",
        
        '/\b(assessment|test|evaluate|check)\b/i' => "Health assessments are important! 📋\n\nOur platform offers:\n• Comprehensive health assessments\n• Mental health evaluations\n• Physical fitness assessments\n• Personalized recommendations\n• Doctor reviews and guidance\n\nTake an assessment from your dashboard to get started!",
        
        '/\b(doctor|physician|medical|healthcare provider)\b/i' => "Connecting with healthcare professionals! 👨‍⚕️👩‍⚕️\n\nYou can:\n• Connect with verified doctors\n• Get personalized recommendations\n• Receive professional guidance\n• Share assessment results\n• Communicate through messages\n\nVisit the 'Connect with Doctors' section to get started!",
        
        '/\b(help|how to|guide|tutorial)\b/i' => "I'm here to help! 🤝\n\nI can assist with:\n• Health and wellness tips\n• Exercise and nutrition advice\n• Platform navigation\n• Feature explanations\n• General health questions\n\nWhat specific topic would you like help with?",
        
        '/\b(thank|thanks|appreciate)\b/i' => "You're very welcome! 😊 I'm glad I could help. Is there anything else you'd like to know about health, wellness, or using this platform?",
        
        '/\b(bye|goodbye|see you|exit)\b/i' => "Goodbye! 👋 Take care of your health. Feel free to come back anytime you have questions. Stay healthy! 💚"
    ];
    
    // Check patterns
    foreach ($healthPatterns as $pattern => $response) {
        if (preg_match($pattern, $message)) {
            return $response;
        }
    }
    
    // Default response for unmatched queries
    return "I'd be happy to help! 😊\n\nI can assist with:\n• Exercise and fitness advice\n• Nutrition and diet tips\n• Sleep and rest recommendations\n• Stress management strategies\n• Mental health support\n• Platform features and navigation\n\nCould you please be more specific about what you'd like to know?";
}

try {
    $response = handleBmiConversation($userMessage);

    if ($response !== null) {
        echo json_encode([
            'success' => true,
            'message' => $response,
            'provider' => 'bmi',
            'timestamp' => date('c')
        ]);
        exit();
    }

    $response = null;
    
    // Try AI API first
    if ($aiConfig['provider'] === 'huggingface') {
        $response = callHuggingFaceAPI($userMessage, $aiConfig);
    }
    
    // Fallback to rule-based responses if API fails
    if ($response === null || empty(trim($response))) {
        $response = getRuleBasedResponse($userMessage);
    }
    
    // Clean up the response
    $response = trim($response);
    
    // If response is too similar to input, use rule-based
    if (stripos($response, $userMessage) !== false && strlen($response) < strlen($userMessage) + 20) {
        $response = getRuleBasedResponse($userMessage);
    }
    
    echo json_encode([
        'success' => true,
        'message' => $response,
        'provider' => $response === null ? 'fallback' : $aiConfig['provider'],
        'timestamp' => date('c')
    ]);
    
} catch (Exception $e) {
    error_log("Chat API Error: " . $e->getMessage());
    
    // Always provide a response, even on error
    $fallbackResponse = getRuleBasedResponse($userMessage);
    
    echo json_encode([
        'success' => true,
        'message' => $fallbackResponse,
        'provider' => 'fallback',
        'timestamp' => date('c')
    ]);
}
