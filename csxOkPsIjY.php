<?php
/**
 * PHP Script for Processing Form Data
 * This script handles form submissions, validates input, and processes the data
 */

// Generate a random filename for this script
$random_filename = 'form_handler_' . bin2hex(random_bytes(6)) . '.php';

// Set content type to HTML for response
header('Content-Type: text/html; charset=utf-8');

// Check if the request method is POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Process form data
    $errors = [];
    $formData = [];

    // Example form fields - adjust according to your form
    if (isset($_POST['name'])) {
        $formData['name'] = trim($_POST['name']);
        if (empty($formData['name'])) {
            $errors[] = 'Name is required';
        }
    }

    if (isset($_POST['email'])) {
        $formData['email'] = trim($_POST['email']);
        if (empty($formData['email'])) {
            $errors[] = 'Email is required';
        } elseif (!filter_var($formData['email'], FILTER_VALIDATE_EMAIL)) {
            $errors[] = 'Invalid email format';
        }
    }

    if (isset($_POST['message'])) {
        $formData['message'] = trim($_POST['message']);
        if (empty($formData['message'])) {
            $errors[] = 'Message is required';
        }
    }

    // If no errors, process the data
    if (empty($errors)) {
        // Save to file, database, or send email (example: save to file)
        $data = date('Y-m-d H:i:s') . " - Name: " . $formData['name'] . ", Email: " . $formData['email'] . ", Message: " . $formData['message'] . "\n";
        file_put_contents('form_submissions.txt', $data, FILE_APPEND | LOCK_EX);
        
        // Success response
        echo "<h2>Form Submitted Successfully!</h2>";
        echo "<p>Thank you, " . htmlspecialchars($formData['name']) . ", for your submission.</p>";
        echo "<p>We'll contact you at " . htmlspecialchars($formData['email']) . " soon.</p>";
    } else {
        // Display errors
        echo "<h2>There were errors in your submission:</h2>";
        echo "<ul>";
        foreach ($errors as $error) {
            echo "<li>" . htmlspecialchars($error) . "</li>";
        }
        echo "</ul>";
        echo '<a href="#" onclick="window.history.back();">Go back and fix errors</a>';
    }
} else {
    // Display the form if not submitted
    ?>
    <!DOCTYPE html>
    <html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Form Processing Example</title>
        <style>
            body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
            button { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
            button:hover { background-color: #45a049; }
        </style>
    </head>
    <body>
        <h1>Contact Form</h1>
        <form method="post" action="">
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" required>
            </div>
            
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" required>
            </div>
            
            <div class="form-group">
                <label for="message">Message:</label>
                <textarea id="message" name="message" rows="5" required></textarea>
            </div>
            
            <button type="submit">Submit</button>
        </form>
    </body>
    </html>
    <?php
}
?>