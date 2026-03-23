<?php
/**
 * Configuration Module
 * Central configuration for URLs and paths
 */

// Get the base URL dynamically
function getBaseUrl() {
    $protocol = isset($_SERVER['HTTPS']) && $_SERVER['HTTPS'] === 'on' ? 'https' : 'http';
    $host = $_SERVER['HTTP_HOST'];
    
    // Get the base path (everything before /public or /doctor)
    $scriptName = $_SERVER['SCRIPT_NAME'];
    $basePath = '';
    
    if (strpos($scriptName, '/public/') !== false) {
        $basePath = substr($scriptName, 0, strpos($scriptName, '/public/'));
    } elseif (strpos($scriptName, '/doctor/') !== false) {
        $basePath = substr($scriptName, 0, strpos($scriptName, '/doctor/'));
    } else {
        // Fallback: remove filename
        $basePath = dirname($scriptName);
    }
    
    return $protocol . '://' . $host . $basePath;
}

// Define constants
define('BASE_URL', getBaseUrl());
define('PUBLIC_URL', BASE_URL . '/public');
define('DOCTOR_URL', BASE_URL . '/doctor');
define('ASSETS_URL', PUBLIC_URL . '/assets');

// Helper function to generate URLs
function url($path = '') {
    $path = ltrim($path, '/');
    return BASE_URL . '/' . $path;
}

function publicUrl($path = '') {
    $path = ltrim($path, '/');
    return PUBLIC_URL . '/' . $path;
}

function doctorUrl($path = '') {
    $path = ltrim($path, '/');
    return DOCTOR_URL . '/' . $path;
}

function assetsUrl($path = '') {
    $path = ltrim($path, '/');
    return ASSETS_URL . '/' . $path;
}

/**
 * Config Class for managing configuration values
 */
class Config {
    private static $config = [];
    
    /**
     * Load configuration from file or environment
     */
    public static function load() {
        // Load from config.php if exists
        $configFile = __DIR__ . '/../../config.php';
        if (file_exists($configFile)) {
            $loadedConfig = include $configFile;
            if (is_array($loadedConfig)) {
                self::$config = array_merge(self::$config, $loadedConfig);
            }
        }
        
        // Load from environment variables
        if (getenv('HUGGINGFACE_API_KEY')) {
            self::$config['HUGGINGFACE_API_KEY'] = getenv('HUGGINGFACE_API_KEY');
        }
    }
    
    /**
     * Get a configuration value
     * 
     * @param string $key Configuration key
     * @param mixed $default Default value if key doesn't exist
     * @return mixed Configuration value or default
     */
    public static function get($key, $default = null) {
        // Load config if not already loaded
        if (empty(self::$config)) {
            self::load();
        }
        
        return self::$config[$key] ?? $default;
    }
    
    /**
     * Set a configuration value
     * 
     * @param string $key Configuration key
     * @param mixed $value Configuration value
     */
    public static function set($key, $value) {
        self::$config[$key] = $value;
    }
    
    /**
     * Check if a configuration key exists
     * 
     * @param string $key Configuration key
     * @return bool
     */
    public static function has($key) {
        if (empty(self::$config)) {
            self::load();
        }
        return isset(self::$config[$key]);
    }
}
