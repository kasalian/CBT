<?php
require './admin/connect.php';
// require 'admin/core.php';

if (isset($_POST['username'], $_POST['password'])) {
    session_start();

    // Escape input to prevent SQL injection
    $name = mysqli_real_escape_string($conn, $_POST['username']);
    $pass = $_POST['password']; // we'll verify against hashed password

    // Query the user
    $qry = "SELECT * FROM student WHERE username='$name' LIMIT 1";
    $qrycheck = $conn->query($qry);

    if ($qrycheck && $qrycheck->num_rows > 0) {
        $fetch = $qrycheck->fetch_assoc();

        // Verify password
        if (password_verify($pass, $fetch['user_password'])) {
            // Set session variables
            $_SESSION['stdid'] = $fetch['id'];
            $_SESSION['user'] = $fetch['username'];
            $_SESSION['name'] = $fetch['fullname'];
            $_SESSION['dept'] = $fetch['dept'];

            echo "True";

            // Update last login date
            $last_log_date = date('Y-m-d H:i:s');
            $update_last_log_date = "UPDATE student SET last_log_date='$last_log_date' WHERE username='$name'";
            $conn->query($update_last_log_date);
        } else {
            // Wrong password
            echo "False";
        }
    } else {
        // User not found
        echo "False";
    }
}
?>