import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"random_image_script_{timestamp}_{random_string}.py"

def main():
    # Generate a random filename for the script
    random_script_name = generate_random_filename()
    
    # For demonstration, let's create a simple image instead of loading an external one
    # since we don't know if any image files exist in the workspace
    image = np.zeros((300, 300, 3), dtype=np.uint8)
    image[:] = [255, 100, 50]  # Blue color background
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
    cv2.circle(image, (150, 150), 50, (0, 0, 255), -1)  # Red circle
    
    # Save the image as well
    cv2.imwrite('generated_image.jpg', image)
    print(f"Image saved as 'generated_image.jpg'")
    
    # Now, copy this script to the randomly named file
    with open(__file__, 'r') as source_file:
        script_content = source_file.read()
    
    with open(random_script_name, 'w') as dest_file:
        dest_file.write(script_content)
    
    print(f"Script copied to: {random_script_name}")

if __name__ == "__main__":
    main()