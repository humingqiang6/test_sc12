<?php
// PHP script to handle form processing
// This script demonstrates form handling with validation and data processing

// Check if form was submitted
if (["REQUEST_METHOD"] == "POST") {
    // Process form data
     = isset(["name"]) ? htmlspecialchars(["name"]) : "";
     = isset(["email"]) ? htmlspecialchars(["email"]) : "";
     = isset(["message"]) ? htmlspecialchars(["message"]) : "";
    
    // Basic validation
     = [];
    
    if (empty()) {
        [] = "Name is required";
    }
    
    if (empty()) {
        [] = "Email is required";
        [] = "Invalid email format";
    }
    
    if (empty()) {
        [] = "Message is required";
    }
    
    // If no errors, process the data
    if (empty()) {
        // Save data to a file or database (example with file)
         = "Name: 
Email: 
Message: 
---
";
        file_put_contents("form_submissions.txt", , FILE_APPEND | LOCK_EX);
        
        // Success message
    }
}

// HTML form
?>
<html>
<head>
    <title>Form Handler</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; }
        input, textarea { width: 300px; padding: 8px; }
        .error { color: red; margin-bottom: 10px; }
        .success { color: green; margin-bottom: 10px; }
    </style>
</head>
<body>
    <h2>Form Handler Example</h2>
    
        <div class="error">
            <ul>
            <?php foreach ( as ): ?>
                <li><?php echo ; ?></li>
            <?php endforeach; ?>
            </ul>
        </div>
    <?php endif; ?>
    
    <?php if (isset()): ?>
        <div class="success"><?php echo ; ?></div>
    <?php endif; ?>
    
    <form method="post" action="<?php echo ["PHP_SELF"]; ?>">
        <div class="form-group">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="<?php echo isset() ?  : ""; ?>">
        </div>
        
        <div class="form-group">
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="<?php echo isset() ?  : ""; ?>">
        </div>
        
        <div class="form-group">
            <label for="message">Message:</label>
            <textarea id="message" name="message" rows="5" cols="50"><?php echo isset() ?  : ""; ?></textarea>
        </div>
        
        <input type="submit" value="Submit">
    </form>
</body>
</html>