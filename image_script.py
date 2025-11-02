import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Load an image (using a placeholder - in a real scenario you'd specify an actual image path)
    # For demonstration purposes, let's create a simple image if no image exists
    sample_image_path = "sample_image.jpg"
    
    # Create a sample image if it doesn't exist
    if not os.path.exists(sample_image_path):
        # Create a simple colored image
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        img[:] = [255, 100, 50]  # Blue, Green, Red values
        # Add some shapes to make it more interesting
        cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 3)
        cv2.putText(img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        cv2.imwrite(sample_image_path, img)
        print(f"Created sample image: {sample_image_path}")
    
    # Load the image
    image = cv2.imread(sample_image_path)
    
    if image is None:
        print(f"Could not load image from {sample_image_path}")
        return
    
    # Check for headless environment before attempting to display
    display_available = os.getenv('DISPLAY') is not None
    
    if display_available:
        try:
            # Display the image
            cv2.imshow('Loaded Image', image)
            
            # Wait for a key press and then close the window
            print("Press any key to close the image window...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
            display_success = True
        except:
            print("Could not display image")
            display_success = False
    else:
        print("Display not available (headless environment detected)")
        display_success = False
    
    # Generate a random filename for the script
    random_script_name = generate_random_filename()
    
    # Read this script's content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the script content to the new random filename
    with open(random_script_name, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to: {random_script_name}")

if __name__ == "__main__":
    main()