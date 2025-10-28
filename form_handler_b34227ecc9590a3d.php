<?php
/**
 * Form Processing Script
 * Handles form submission and processes the data
 */

// Function to generate a random string
function generateRandomString($length = 10) {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $randomString = '';
    for ($i = 0; $i < $length; $i++) {
        $randomString .= $characters[rand(0, strlen($characters) - 1)];
    }
    return $randomString;
}

// Check if form was submitted
if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    // Process form data
    $formData = array();
    
    // Process all POST data
    foreach ($_POST as $key => $value) {
        // Sanitize input
        $formData[$key] = htmlspecialchars(strip_tags(trim($value)));
    }
    
    // Generate a random filename for the output
    $randomFileName = 'form_data_' . generateRandomString() . '.txt';
    $filePath = __DIR__ . '/' . $randomFileName;
    
    // Save form data to a file
    $fileContent = "Form Submission Data:\n";
    $fileContent .= "Date: " . date('Y-m-d H:i:s') . "\n";
    $fileContent .= "------------------------\n";
    
    foreach ($formData as $field => $value) {
        $fileContent .= "$field: $value\n";
    }
    
    $fileContent .= "\n";
    
    // Write to file
    if (file_put_contents($filePath, $fileContent)) {
        echo "<h2>Form Submitted Successfully!</h2>";
        echo "<p>Your data has been saved to: $randomFileName</p>";
        echo "<p>Submitted data:</p><pre>" . print_r($formData, true) . "</pre>";
    } else {
        echo "<h2>Error!</h2>";
        echo "<p>There was an error saving your form data.</p>";
    }
} else {
    // Display a simple form for testing
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Form Processing Example</title>
    </head>
    <body>
        <h2>Sample Form</h2>
        <form method="post" action="">
            <p>
                <label for="name">Name:</label><br>
                <input type="text" id="name" name="name" required>
            </p>
            <p>
                <label for="email">Email:</label><br>
                <input type="email" id="email" name="email" required>
            </p>
            <p>
                <label for="message">Message:</label><br>
                <textarea id="message" name="message"></textarea>
            </p>
            <p>
                <input type="submit" value="Submit">
            </p>
        </form>
    </body>
    </html>
    <?php
}
?>