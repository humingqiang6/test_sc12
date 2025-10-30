import json
import random
import string
import os


def save_user_data(user_dict, directory="./user_data/"):
    """
    Manipulates a user data dictionary and saves it to a file with a random name.
    
    Args:
        user_dict (dict): Dictionary containing user data
        directory (str): Directory where the file will be saved (default: "./user_data/")
        
    Returns:
        str: The full path of the saved file
    """
    # Ensure the directory exists
    os.makedirs(directory, exist_ok=True)
    
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=12))
    file_path = os.path.join(directory, f"{random_filename}.json")
    
    # Manipulate the dictionary if needed (example: add timestamp)
    import datetime
    user_dict['saved_at'] = datetime.datetime.now().isoformat()
    
    # Write the dictionary to the file
    with open(file_path, 'w', encoding='utf-8') as file:
        json.dump(user_dict, file, ensure_ascii=False, indent=4)
    
    return file_path


# Example usage:
if __name__ == "__main__":
    # Sample user data
    user_data = {
        "name": "John Doe",
        "email": "john.doe@example.com",
        "age": 30,
        "city": "New York"
    }
    
    # Save the user data to a file with random name
    saved_file = save_user_data(user_data)
    print(f"User data saved to: {saved_file}")
    
    # Verify the file was created
    print(f"File exists: {os.path.exists(saved_file)}")
    
    # Read back the data to verify
    with open(saved_file, 'r', encoding='utf-8') as file:
        loaded_data = json.load(file)
        print("Loaded data:", loaded_data)