import random
import string
import os

def create_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Selenium test code that would open Google
selenium_code = '''from selenium import webdriver
from selenium.webdriver.common.by import By
import time

def test_open_google():
    # Initialize the driver (this would require proper browser setup)
    # For this example, we're just showing the code structure
    try:
        # In a real environment you would do:
        # driver = webdriver.Chrome()  # or Firefox(), etc.
        # driver.get("https://www.google.com")
        # assert "Google" in driver.title
        # print("Successfully opened Google!")
        # driver.quit()
        
        # For this example, we'll just simulate the process
        print("Selenium test would open Google in a browser")
        print("This is a placeholder for the actual Selenium test")
        
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    test_open_google()
'''

# Generate a random filename
random_filename = create_random_filename()

# Write the selenium code to the randomly named file
with open(random_filename, 'w') as f:
    f.write(selenium_code)

print(f"Selenium test saved to: {random_filename}")
print("File contents:")
print(selenium_code)