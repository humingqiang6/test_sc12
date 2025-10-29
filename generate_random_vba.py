import random
import string
import os

# Read the content of the original VBA file
with open('/workspace/format_excel_sheet.vba', 'r') as original_file:
    vba_content = original_file.read()

# Generate a random filename with .vba extension
def generate_random_filename():
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}.vba"

# Generate random filename
random_filename = generate_random_filename()
random_filepath = f"/workspace/{random_filename}"

# Write the content to the new random-named file
with open(random_filepath, 'w') as random_file:
    random_file.write(vba_content)

print(f"VBA macro saved to randomly named file: {random_filepath}")
print("File contents:")
print(vba_content)