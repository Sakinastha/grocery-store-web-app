<?php
error_reporting(E_ALL);
ini_set('display_errors', 1);

// Your existing code starts here...
$servername = "localhost";
$username = "root";
$password = "root"; // Default MAMP password
$dbname = "grocery_store";

// Connect to MySQL
$conn = new mysqli($servername, $username, $password, $dbname);

// Check connection
if ($conn->connect_error) {
  die("Connection failed: " . $conn->connect_error);
}



$servername = "localhost";
$username = "root";
$password = "root"; // Default MAMP password
$dbname = "grocery_store";

// Connect to MySQL
$conn = new mysqli($servername, $username, $password, $dbname);

// Check connection
if ($conn->connect_error) {
  die("Connection failed: " . $conn->connect_error);
}

// Handle form submission
if ($_SERVER["REQUEST_METHOD"] == "POST") {
  $username = trim($_POST['username']);
  $email = trim($_POST['email']);
  $password = password_hash(trim($_POST['password']), PASSWORD_DEFAULT); // Encrypt password

  // Validate email format
  if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
    die("Invalid email format.");
  }

  // Insert into users table
  $sql = "INSERT INTO users (username, email, password) VALUES (?, ?, ?)";
  $stmt = $conn->prepare($sql);
  $stmt->bind_param("sss", $username, $email, $password);

  if ($stmt->execute()) {
    echo "<h3 style='font-family:sans-serif; color:green;'>✅ Registration successful!</h3>";
    echo "<a href='login.html'>Click here to log in</a>";
  } else {
    echo "<h3 style='font-family:sans-serif; color:red;'>❌ Error: " . $stmt->error . "</h3>";
  }

  $stmt->close();
}

$conn->close();
?>
