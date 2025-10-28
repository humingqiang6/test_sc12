<?php
/**
 * Form Processing Script
 * Handles form submission, validates data, and saves to a file
 */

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
    $name = isset($_POST['name']) ? trim($_POST['name']) : '';
    $email = isset($_POST['email']) ? trim($_POST['email']) : '';
    $message = isset($_POST['message']) ? trim($_POST['message']) : '';
    
    // Validate required fields
    $errors = [];
    
    if (empty($name)) {
        $errors[] = "Name is required";
    }
    
    if (empty($email)) {
        $errors[] = "Email is required";
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Invalid email format";
    }
    
    if (empty($message)) {
        $errors[] = "Message is required";
    }
    
    // If no errors, process the data
    if (empty($errors)) {
        // Prepare data to save
        $formData = [
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        ];
        
        // Generate a random filename
        $randomFilename = generateRandomFilename('txt');
        $filePath = __DIR__ . '/' . $randomFilename;
        
        // Save form data to the randomly named file
        $dataToSave = "Form Submission Data:\n";
        $dataToSave .= "Name: " . $formData['name'] . "\n";
        $dataToSave .= "Email: " . $formData['email'] . "\n";
        $dataToSave .= "Message: " . $formData['message'] . "\n";
        $dataToSave .= "Timestamp: " . $formData['timestamp'] . "\n";
        $dataToSave .= str_repeat("-", 40) . "\n\n";
        
        file_put_contents($filePath, $dataToSave, FILE_APPEND | LOCK_EX);
        
        echo "<h2>Form submitted successfully!</h2>";
        echo "<p>Data saved to file: <strong>" . $randomFilename . "</strong></p>";
        echo "<p><a href='form.html'>Back to Form</a></p>";
    } else {
        // Display errors
        echo "<h2>Errors occurred while processing your form:</h2>";
        echo "<ul>";
        foreach ($errors as $error) {
            echo "<li>" . htmlspecialchars($error) . "</li>";
        }
        echo "</ul>";
        echo "<p><a href='form.html'>Back to Form</a></p>";
    }
} else {
    // If accessed directly without POST, redirect or show an error
    header("HTTP/1.1 403 Forbidden");
    echo "<h2>Access denied. Please submit the form.</h2>";
    echo "<p><a href='form.html'>Back to Form</a></p>";
}
?>