#!/usr/bin/env python3
import os
import random
import string

# Generate a random filename with .html extension
random_name = 'hello_world_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.html'
file_path = os.path.join('/workspace', random_name)

# Create the HTML content
html_content = '''<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hello World Page</title>
</head>
<body>
    <h1>Hello, World!</h1>
</body>
</html>'''

# Write the content to the file
with open(file_path, 'w') as f:
    f.write(html_content)

print('Created file: ' + file_path)