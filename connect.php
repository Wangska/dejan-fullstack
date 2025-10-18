<?php

// Get environment variables for Coolify deployment
$servername = getenv('DB_HOST');
$username   = getenv('DB_USERNAME');
$password   = getenv('DB_PASSWORD');
$dbname     = getenv('DB_DATABASE');
$port       = getenv('DB_PORT') ?: '3306';

// Validate that all required environment variables are set
if (!$servername || !$username || !$password || !$dbname) {
    die("Database configuration error: Missing required environment variables. Please check your Coolify environment variables.");
}

try {
    // Create PDO connection with proper error handling
    $dsn = "mysql:host=$servername;port=$port;dbname=$dbname;charset=utf8mb4";
    $conn = new PDO($dsn, $username, $password, [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        PDO::ATTR_EMULATE_PREPARES => false,
    ]);
    
    // Test the connection
    $conn->query("SELECT 1");
    
} catch(PDOException $e) {
    die("Database connection failed: " . $e->getMessage() . "\nPlease check your database configuration in Coolify.");
}
?>
