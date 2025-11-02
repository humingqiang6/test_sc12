import cv2
import numpy as np
import random
import string
import os

def load_and_display_image(image_path):
    """
    Load an image, display it, and save it with a random filename
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Display the image info (in headless environment, we skip GUI display)
    height, width, channels = img.shape
    print(f"Image loaded successfully!")
    print(f"Dimensions: {width}x{height}, Channels: {channels}")
    
    # Skip GUI display in headless environment
    # cv2.imshow('Loaded Image', img)
    # print("Press any key to close the image window...")
    # cv2.waitKey(0)  # Wait for a key press
    # cv2.destroyAllWindows()  # Close the image window
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    random_filename = f"{random_name}.jpg"
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, img)
    
    if success:
        print(f"Image saved as: {random_filename}")
    else:
        print("Error: Could not save the image")

# Example usage
if __name__ == "__main__":
    # For this example, we'll create a simple test image if one doesn't exist
    test_image_path = "test_image.jpg"
    
    # Create a sample image if it doesn't exist
    if not os.path.exists(test_image_path):
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 0]  # Blue color
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 3)  # Green rectangle
        cv2.putText(sample_img, 'TEST IMAGE', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        cv2.imwrite(test_image_path, sample_img)
        print(f"Created test image: {test_image_path}")
    
    # Load and process the image
    load_and_display_image(test_image_path)