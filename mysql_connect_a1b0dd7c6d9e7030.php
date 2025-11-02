<?php
/**
 * PHP Script to Connect to MySQL Database
 * 
 * This script demonstrates how to connect to a MySQL database using both
 * MySQLi (procedural and object-oriented) and PDO methods.
 */

// Database configuration
$servername = "localhost";        // Server address
$username = "your_username";      // Database username
$password = "your_password";      // Database password
$dbname = "your_database";        // Database name
$port = 3306;                    // MySQL port (default: 3306)

// Method 1: MySQLi Object-Oriented
echo "<h3>Method 1: MySQLi Object-Oriented</h3>\n";
\$conn1 = new mysqli(\$servername, \$username, \$password, \$dbname, \$port);

// Check connection
if (\$conn1->connect_error) {
    die("Connection failed: " . \$conn1->connect_error);
}
echo "Connected successfully to MySQL using MySQLi OOP<br>\n";

// Perform a simple query to test the connection
\$result = \$conn1->query("SELECT VERSION() as mysql_version");
if (\$result) {
    \$row = \$result->fetch_assoc();
    echo "MySQL Version: " . \$row['mysql_version'] . "<br>\n";
}
\$conn1->close();
echo "Connection closed<br>\n";

// Method 2: MySQLi Procedural
echo "<h3>Method 2: MySQLi Procedural</h3>\n";
\$conn2 = mysqli_connect(\$servername, \$username, \$password, \$dbname, \$port);

// Check connection
if (!$conn2) {
    die("Connection failed: " . mysqli_connect_error());
}
echo "Connected successfully to MySQL using MySQLi Procedural<br>\n";

// Perform a simple query to test the connection
\$result = mysqli_query(\$conn2, "SELECT VERSION() as mysql_version");
if (\$result) {
    \$row = mysqli_fetch_assoc(\$result);
    echo "MySQL Version: " . \$row['mysql_version'] . "<br>\n";
}
mysqli_close(\$conn2);
echo "Connection closed<br>\n";

// Method 3: PDO
echo "<h3>Method 3: PDO</h3>\n";
try {
    \$dsn = "mysql:host=\$servername;port=\$port;dbname=\$dbname";
    \$conn3 = new PDO(\$dsn, \$username, \$password);
    
    // Set the PDO error mode to exception
    \$conn3->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    echo "Connected successfully to MySQL using PDO<br>\n";
    
    // Perform a simple query to test the connection
    \$stmt = \$conn3->prepare("SELECT VERSION() as mysql_version");
    \$stmt->execute();
    \$result = \$stmt->fetch(PDO::FETCH_ASSOC);
    echo "MySQL Version: " . \$result['mysql_version'] . "<br>\n";
    
    \$conn3 = null; // Close connection
    echo "Connection closed<br>\n";
} catch(PDOException \$e) {
    echo "Connection failed: " . \$e->getMessage() . "<br>\n";
}

echo "<p>All connection methods completed.</p>\n";
?>