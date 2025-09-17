<?php
$servername = "localhost";
$username = "root";
$password = "root"; // default MAMP MySQL password
$dbname = "grocery_store";

// Connect to database
$conn = new mysqli($servername, $username, $password, $dbname);
if ($conn->connect_error) {
  die("Connection failed: " . $conn->connect_error);
}

if ($_SERVER["REQUEST_METHOD"] == "POST") {
  $email = trim($_POST['email']);
  $password = trim($_POST['password']);

  $sql = "SELECT id, username, password FROM users WHERE email = ?";
  $stmt = $conn->prepare($sql);
  $stmt->bind_param("s", $email);
  $stmt->execute();
  $stmt->store_result();

  if ($stmt->num_rows > 0) {
    $stmt->bind_result($id, $username, $hashed_password);
    $stmt->fetch();

    if (password_verify($password, $hashed_password)) {
      echo "<h3 style='font-family:sans-serif; color:green;'>✅ Login successful! Welcome, $username</h3>";
      // In future: redirect to homepage/dashboard
    } else {
      echo "<h3 style='font-family:sans-serif; color:red;'>❌ Incorrect password.</h3>";
    }
  } else {
    echo "<h3 style='font-family:sans-serif; color:red;'>❌ No account found with that email.</h3>";
  }

  $stmt->close();
}
$conn->close();
?>
