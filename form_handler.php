<?php
/**
 * Form Processing Script
 * Handles form submission and processes the data
 */

// Function to generate a random string for filename
function generateRandomString($length = 12) {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $randomString = '';
    for ($i = 0; $i < $length; $i++) {
        $randomString .= $characters[rand(0, strlen($characters) - 1)];
    }
    return $randomString;
}

// Process form data if form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Collect form data
    $formData = [];
    foreach ($_POST as $key => $value) {
        // Sanitize input data
        $formData[$key] = htmlspecialchars(strip_tags(trim($value)));
    }
    
    // Example: Save form data to a file
    $randomFileName = '/workspace/' . generateRandomString() . '.txt';
    $dataToSave = "Form Submission - " . date('Y-m-d H:i:s') . "\n";
    foreach ($formData as $key => $value) {
        $dataToSave .= "$key: $value\n";
    }
    $dataToSave .= "---\n";
    
    file_put_contents($randomFileName, $dataToSave);
    
    // Set success message
    $message = "Form submitted successfully! Data saved to: " . basename($randomFileName);
    $messageType = "success";
} else {
    // Display form if not submitted
    $formData = [];
    $message = "";
    $messageType = "";
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Form Handler</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input, textarea, select { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
        button { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
        button:hover { background-color: #45a049; }
        .message { padding: 10px; margin: 10px 0; border-radius: 4px; }
        .success { background-color: #d4edda; color: #155724; border: 1px solid #c3e6cb; }
        .error { background-color: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; }
    </style>
</head>
<body>
    <?php if ($message): ?>
        <div class="message <?php echo $messageType; ?>">
            <?php echo $message; ?>
        </div>
    <?php endif; ?>
    
    <h1>Form Handler Example</h1>
    <form method="post" action="">
        <div class="form-group">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="<?php echo isset($formData['name']) ? $formData['name'] : ''; ?>" required>
        </div>
        
        <div class="form-group">
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="<?php echo isset($formData['email']) ? $formData['email'] : ''; ?>" required>
        </div>
        
        <div class="form-group">
            <label for="message">Message:</label>
            <textarea id="message" name="message" rows="5"><?php echo isset($formData['message']) ? $formData['message'] : ''; ?></textarea>
        </div>
        
        <button type="submit">Submit Form</button>
    </form>
</body>
</html>