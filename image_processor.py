import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension=".jpg"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def process_image(input_path):
    """Load and save an image with a random filename (skip display in headless environment)."""
    # Load the image
    img = cv2.imread(input_path)
    
    if img is None:
        print(f"Error: Could not load image from {input_path}")
        return
    
    # In a headless environment, we'll skip displaying the image
    print("Image loaded successfully (skipping display in headless environment)")
    
    # Generate a random filename for saving as a Python file
    random_filename = generate_random_filename(".py")
    
    # Save the image with the random filename as a Python file
    success = cv2.imwrite(random_filename, img)
    
    if success:
        print(f"Image saved successfully as {random_filename}")
    else:
        print(f"Failed to save image as {random_filename}")

# Example usage
if __name__ == "__main__":
    # For demonstration, we'll create a simple image if one doesn't exist
    sample_img_path = "sample_image.jpg"
    
    # Create a sample image if it doesn't exist
    if not os.path.exists(sample_img_path):
        # Create a simple colored image
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 50]  # Blue, Green, Red values
        # Add some shapes to make it more interesting
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 2)
        cv2.circle(sample_img, (150, 150), 50, (0, 0, 255), -1)
        cv2.imwrite(sample_img_path, sample_img)
        print(f"Created sample image: {sample_img_path}")
    
    # Process the image
    process_image(sample_img_path)