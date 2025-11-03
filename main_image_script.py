import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def create_image_processing_script():
    """Create a Python script that loads and processes an image."""
    # The content of the new Python script
    script_content = '''import cv2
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
'''
    
    # Generate a random filename for the Python script
    random_script_name = generate_random_filename(".py")
    
    # Write the content to the new Python file
    with open(random_script_name, 'w') as f:
        f.write(script_content)
    
    print(f"Python script created successfully as {random_script_name}")
    return random_script_name

def main():
    # First, create a sample image if it doesn't exist
    sample_img_path = "sample_image.jpg"
    
    if not os.path.exists(sample_img_path):
        # Create a simple colored image
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 50]  # Blue, Green, Red values
        # Add some shapes to make it more interesting
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 2)
        cv2.circle(sample_img, (150, 150), 50, (0, 0, 255), -1)
        cv2.imwrite(sample_img_path, sample_img)
        print(f"Created sample image: {sample_img_path}")
    
    # Create the random Python script
    random_script = create_image_processing_script()
    
    print(f"Main script completed. Created {random_script} with image processing code.")

if __name__ == "__main__":
    main()