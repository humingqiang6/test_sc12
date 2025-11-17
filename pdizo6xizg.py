import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def load_display_save_image(image_path):
    """Load an image, skip display in headless environment, and save this script with a random name"""
    
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Skip display in headless environment to avoid GUI issues
    print("Image loaded successfully")
    print("Skipping image display (headless environment)")
    
    # Generate a random filename for this script
    random_filename = generate_random_filename()
    
    # Read the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the script content to the new file with random name
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved with random name: {random_filename}")

if __name__ == "__main__":
    # For demonstration, we'll create a simple image if no image is provided
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 0]  # Blue color
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
    cv2.putText(sample_image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    # Save the sample image
    sample_image_path = "sample_image.jpg"
    cv2.imwrite(sample_image_path, sample_image)
    
    # Now process the image
    load_display_save_image(sample_image_path)