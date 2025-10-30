<?php
/**
 * PHP Script to Connect to MySQL Database
 * 
 * This script demonstrates how to connect to a MySQL database using both
 * MySQLi (procedural and object-oriented) and PDO methods.
 */

// Database configuration
$servername = "localhost";      // Change this to your MySQL server address
$username = "your_username";    // Change this to your MySQL username
$password = "your_password";    // Change this to your MySQL password
$database = "your_database";    // Change this to your database name (optional)

// Method 1: MySQLi Object-Oriented
echo "<h3>Method 1: MySQLi Object-Oriented</h3>\n";
$mysqli = new mysqli($servername, $username, $password, $database);

// Check connection
if ($mysqli->connect_error) {
    die("Connection failed: " . $mysqli->connect_error);
}
echo "Connected successfully to MySQL using MySQLi OOP<br>\n";

// Perform a simple query to test the connection
$result = $mysqli->query("SELECT VERSION() as version");
if ($result) {
    $row = $result->fetch_assoc();
    echo "MySQL Version: " . $row['version'] . "<br>\n";
}

// Close connection
$mysqli->close();

// Method 2: MySQLi Procedural
echo "<h3>Method 2: MySQLi Procedural</h3>\n";
$connection = mysqli_connect($servername, $username, $password, $database);

// Check connection
if (!$connection) {
    die("Connection failed: " . mysqli_connect_error());
}
echo "Connected successfully to MySQL using MySQLi Procedural<br>\n";

// Perform a simple query to test the connection
$result = mysqli_query($connection, "SELECT VERSION() as version");
if ($result) {
    $row = mysqli_fetch_assoc($result);
    echo "MySQL Version: " . $row['version'] . "<br>\n";
}

// Close connection
mysqli_close($connection);

// Method 3: PDO
echo "<h3>Method 3: PDO</h3>\n";
try {
    $pdo = new PDO("mysql:host=$servername;dbname=$database", $username, $password);
    // Set the PDO error mode to exception
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    echo "Connected successfully to MySQL using PDO<br>\n";
    
    // Perform a simple query to test the connection
    $stmt = $pdo->query("SELECT VERSION() as version");
    $row = $stmt->fetch(PDO::FETCH_ASSOC);
    echo "MySQL Version: " . $row['version'] . "<br>\n";
} catch(PDOException $e) {
    echo "Connection failed: " . $e->getMessage() . "<br>\n";
}

// Close connection
$pdo = null;

echo "<p>All connection methods completed.</p>\n";
?>