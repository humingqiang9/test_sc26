<?php
// PHP script to handle form processing
// This script processes form data and saves it to a file

// Function to generate a random filename
function generateRandomFilename($extension = 'txt') {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $randomString = '';
    for ($i = 0; $i < 10; $i++) {
        $randomString .= $characters[rand(0, strlen($characters) - 1)];
    }
    return $randomString . '.' . $extension;
}

// Check if form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Collect form data
    $formData = [];
    
    // Process all POST data
    foreach ($_POST as $key => $value) {
        if (is_array($value)) {
            $formData[$key] = implode(', ', $value);
        } else {
            $formData[$key] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
        }
    }
    
    // Generate a random filename
    $randomFileName = generateRandomFilename('txt');
    $filePath = __DIR__ . '/' . $randomFileName;
    
    // Prepare data to save
    $output = "Form Data Saved: " . date('Y-m-d H:i:s') . "\n";
    $output .= "----------------------------------------\n";
    foreach ($formData as $key => $value) {
        $output .= $key . ': ' . $value . "\n";
    }
    $output .= "----------------------------------------\n\n";
    
    // Save form data to the randomly named file
    if (file_put_contents($filePath, $output, FILE_APPEND | LOCK_EX)) {
        echo "<h2>Form submitted successfully!</h2>";
        echo "<p>Form data saved to: <strong>" . $randomFileName . "</strong></p>";
        echo "<p><a href='./'>Back to form</a></p>";
    } else {
        echo "<h2>Error saving form data!</h2>";
        echo "<p>Please try again.</p>";
    }
} else {
    // Display the form if not submitted
    ?>
    <!DOCTYPE html>
    <html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Form Processing Example</title>
        <style>
            body {
                font-family: Arial, sans-serif;
                max-width: 600px;
                margin: 50px auto;
                padding: 20px;
            }
            .form-group {
                margin-bottom: 15px;
            }
            label {
                display: block;
                margin-bottom: 5px;
                font-weight: bold;
            }
            input, textarea, select {
                width: 100%;
                padding: 8px;
                border: 1px solid #ccc;
                border-radius: 4px;
                box-sizing: border-box;
            }
            button {
                background-color: #4CAF50;
                color: white;
                padding: 10px 15px;
                border: none;
                border-radius: 4px;
                cursor: pointer;
            }
            button:hover {
                background-color: #45a049;
            }
        </style>
    </head>
    <body>
        <h1>Contact Form</h1>
        <form method="POST" action="">
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" required>
            </div>
            
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" required>
            </div>
            
            <div class="form-group">
                <label for="subject">Subject:</label>
                <input type="text" id="subject" name="subject" required>
            </div>
            
            <div class="form-group">
                <label for="message">Message:</label>
                <textarea id="message" name="message" rows="5" required></textarea>
            </div>
            
            <div class="form-group">
                <label>Preferred Contact Method:</label>
                <div>
                    <input type="radio" id="contact_email" name="contact_method" value="Email" checked>
                    <label for="contact_email">Email</label>
                </div>
                <div>
                    <input type="radio" id="contact_phone" name="contact_method" value="Phone">
                    <label for="contact_phone">Phone</label>
                </div>
            </div>
            
            <div class="form-group">
                <label for="interests">Interests (select all that apply):</label>
                <select id="interests" name="interests[]" multiple size="4">
                    <option value="technology">Technology</option>
                    <option value="sports">Sports</option>
                    <option value="music">Music</option>
                    <option value="travel">Travel</option>
                </select>
            </div>
            
            <button type="submit">Submit Form</button>
        </form>
    </body>
    </html>
    <?php
}
?>