<?php
/**
 * PHP Script for Form Processing
 * This script handles form submission, validates input, and saves data
 */

// Set content type
header('Content-Type: text/html; charset=utf-8');

// Define the file where form data will be stored
$dataFile = 'form_data.txt';

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if the form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Initialize variables
    $name = $email = $message = "";
    $nameErr = $emailErr = "";
    $isValid = true;
    
    // Process Name
    if (empty($_POST["name"])) {
        $nameErr = "Name is required";
        $isValid = false;
    } else {
        $name = sanitizeInput($_POST["name"]);
        // Check if name only contains letters and whitespace
        if (!preg_match("/^[a-zA-Z-' ]*$/", $name)) {
            $nameErr = "Only letters and white space allowed";
            $isValid = false;
        }
    }
    
    // Process Email
    if (empty($_POST["email"])) {
        $emailErr = "Email is required";
        $isValid = false;
    } else {
        $email = sanitizeInput($_POST["email"]);
        // Check if email address is well-formed
        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $emailErr = "Invalid email format";
            $isValid = false;
        }
    }
    
    // Process Message
    if (empty($_POST["message"])) {
        $message = "";
    } else {
        $message = sanitizeInput($_POST["message"]);
    }
    
    // If all data is valid, save to file
    if ($isValid) {
        // Prepare data for saving
        $formData = array(
            'timestamp' => date('Y-m-d H:i:s'),
            'name' => $name,
            'email' => $email,
            'message' => $message
        );
        
        // Convert to string format
        $dataString = "Time: " . $formData['timestamp'] . 
                     " | Name: " . $formData['name'] . 
                     " | Email: " . $formData['email'] . 
                     " | Message: " . $formData['message'] . 
                     "\n";
        
        // Save data to file
        if (file_put_contents($dataFile, $dataString, FILE_APPEND | LOCK_EX)) {
            $successMessage = "Form submitted successfully! Data saved to file.";
        } else {
            $errorMessage = "Error saving data to file.";
        }
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Form Handler</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 600px;
            margin: 50px auto;
            padding: 20px;
        }
        .error {
            color: red;
        }
        .success {
            color: green;
        }
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }
        input[type="text"], input[type="email"], textarea {
            width: 100%;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
        }
        textarea {
            height: 100px;
        }
        input[type="submit"] {
            background-color: #4CAF50;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        input[type="submit"]:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>
    <h1>Form Processing Example</h1>
    
    <?php if (isset($successMessage)): ?>
        <p class="success"><?php echo $successMessage; ?></p>
    <?php endif; ?>
    
    <?php if (isset($errorMessage)): ?>
        <p class="error"><?php echo $errorMessage; ?></p>
    <?php endif; ?>
    
    <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>">
        <div class="form-group">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="<?php echo isset($name) ? $name : ''; ?>" required>
            <span class="error"><?php echo isset($nameErr) ? $nameErr : ''; ?></span>
        </div>
        
        <div class="form-group">
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="<?php echo isset($email) ? $email : ''; ?>" required>
            <span class="error"><?php echo isset($emailErr) ? $emailErr : ''; ?></span>
        </div>
        
        <div class="form-group">
            <label for="message">Message:</label>
            <textarea id="message" name="message"><?php echo isset($message) ? $message : ''; ?></textarea>
        </div>
        
        <input type="submit" value="Submit">
    </form>
    
    <h2>How this script works:</h2>
    <ul>
        <li>Validates form input (name and email)</li>
        <li>Sanitizes all input to prevent XSS attacks</li>
        <li>Saves form data to a text file with timestamp</li>
        <li>Provides error messages for invalid input</li>
        <li>Uses proper HTML form handling</li>
    </ul>
</body>
</html>