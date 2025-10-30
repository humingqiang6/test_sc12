import os
import random
import string
from datetime import datetime

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Create a random string of letters and numbers
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    filename = f"macro_{random_string}_{timestamp}.vba"
    return filename

def read_macro_content():
    """Read the VBA macro content from the .bas file"""
    with open('format_excel_macro.bas', 'r') as file:
        return file.read()

def save_random_vba_file():
    """Save the macro to a randomly named .vba file"""
    macro_content = read_macro_content()
    random_filename = generate_random_vba_filename()
    
    with open(random_filename, 'w') as file:
        file.write(macro_content)
    
    print(f"VBA macro saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    save_random_vba_file()