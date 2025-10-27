import random
import string
import os
from datetime import datetime

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    return f"macro_{random_string}_{timestamp}.vba"

def main():
    # Read the VBA macro content
    with open('/workspace/format_excel_macro.bas', 'r') as f:
        vba_content = f.read()
    
    # Generate a random filename
    random_filename = generate_random_vba_filename()
    
    # Write the content to the new file
    with open(f'/workspace/{random_filename}', 'w') as f:
        f.write(vba_content)
    
    print(f"VBA macro saved to: /workspace/{random_filename}")

if __name__ == "__main__":
    main()