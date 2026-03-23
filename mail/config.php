<?php
/**
 * Email Configuration
 * SMTP settings for PHPMailer
 */

return [
    'smtp' => [
        'host' => 'smtp.gmail.com',
        'username' => 'lukeedwin81@gmail.com',
        'password' => 'bpklbnlrdvnqtlvf',
        'port' => 587,
        'encryption' => 'tls', // 'tls' or 'ssl'
        'auth' => true
    ],
    'from' => [
        'email' => 'lukeedwin81@gmail.com',
        'name' => 'Health Tracker'
    ],
    'admin' => [
        'email' => 'lukeedwin81@gmail.com',
        'name' => 'Health Tracker Admin'
    ],
    'base_url' => 'http://localhost/health-tracker'
];
