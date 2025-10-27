import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def load_and_display_image(image_path):
    """Load an image, display it if possible, and save this script with a random name."""
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Print image information instead of displaying it (to avoid GUI issues in headless environments)
    height, width, channels = img.shape
    print(f"Image loaded successfully: {width}x{height} pixels, {channels} channels")
    
    # Read the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the script with the random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as: {random_filename}")

if __name__ == "__main__":
    # For demonstration, we'll create a simple image if one doesn't exist
    test_image_path = "test_image.jpg"
    
    # Create a sample image if it doesn't exist
    if not os.path.exists(test_image_path):
        # Create a simple colored image
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:, :100] = [255, 0, 0]    # Blue region
        sample_img[:, 100:200] = [0, 255, 0]  # Green region
        sample_img[:, 200:] = [0, 0, 255]   # Red region
        cv2.imwrite(test_image_path, sample_img)
        print(f"Created sample image: {test_image_path}")
    
    # Load and display the image
    load_and_display_image(test_image_path)