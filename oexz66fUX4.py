import cv2
import numpy as np
import os

def process_image(input_path):
    """Load and save an image (in headless environment)."""
    # Load the image
    img = cv2.imread(input_path)
    
    if img is None:
        print(f"Error: Could not load image from {input_path}")
        return
    
    print("Image loaded successfully")
    
    # Save the image with a new name
    output_filename = "processed_" + os.path.basename(input_path)
    success = cv2.imwrite(output_filename, img)
    
    if success:
        print(f"Image saved successfully as {output_filename}")
    else:
        print(f"Failed to save image as {output_filename}")

if __name__ == "__main__":
    # Example usage
    sample_img_path = "sample_image.jpg"
    if os.path.exists(sample_img_path):
        process_image(sample_img_path)
    else:
        print(f"Sample image {sample_img_path} not found")
