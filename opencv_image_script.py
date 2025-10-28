import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension='.jpg'):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return random_name + extension

def main():
    # Load an image (using a placeholder path - you'll need to update this to your image path)
    # For demonstration purposes, we'll create a simple image instead
    image = np.zeros((300, 300, 3), dtype=np.uint8)
    image[:] = [255, 100, 50]  # Fill with orange color
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(image, 'OpenCV Demo', (80, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Check if we're in a headless environment before attempting to display
    import os
    display = os.environ.get('DISPLAY')
    if display:
        try:
            # Display the image
            cv2.imshow('Loaded Image', image)
            cv2.waitKey(1)  # Brief wait to allow window to initialize
            print("Image displayed successfully")
            cv2.waitKey(0)  # Wait for a key press
            cv2.destroyAllWindows()  # Close all OpenCV windows
        except cv2.error as e:
            print(f"Could not display image: {e}")
            print("Continuing to save the image...")
    else:
        print("Running in headless environment - skipping image display")
    
    # Generate a random filename and save the image
    random_filename = generate_random_filename('.jpg')
    cv2.imwrite(random_filename, image)
    print(f"Image saved as: {random_filename}")

if __name__ == "__main__":
    main()