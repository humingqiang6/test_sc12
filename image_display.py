import cv2
import random
import string

# Generate a random filename for the .py file
def generate_random_filename(length=8):
    characters = string.ascii_lowercase + string.digits
    return ''.join(random.choice(characters) for _ in range(length))

# Load and display an image
def display_and_save_image(image_path):
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return None
    
    # Create a window and display the image
    cv2.imshow('Image', image)
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Generate random filename and save the script
    random_name = generate_random_filename()
    script_filename = f"{random_name}.py"
    
    # Create the content for the new script
    script_content = f'''import cv2

# Load and display the image
image = cv2.imread('{image_path}')
if image is not None:
    cv2.imshow('Image', image)
    cv2.waitKey(0)
    cv2.destroyAllWindows()
else:
    print("Error loading image")
'''
    
    # Save the script to the randomly named file
    with open(script_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to: {script_filename}")
    return script_filename

if __name__ == "__main__":
    # Replace with your image path
    image_path = "path/to/your/image.jpg"
    display_and_save_image(image_path)
