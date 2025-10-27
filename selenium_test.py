import random
import string
from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from selenium.webdriver.common.by import By
import time

def create_selenium_test():
    # Selenium test code to open Google
    selenium_code = '''from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from selenium.webdriver.common.by import By
import time

# Initialize the Chrome driver
driver = webdriver.Chrome()

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait for the page to load
    time.sleep(3)
    
    print("Successfully opened Google!")
    
    # Optional: Perform some action like searching
    # search_box = driver.find_element(By.NAME, "q")
    # search_box.send_keys("Selenium test")
    # search_box.submit()
    # time.sleep(2)
    
finally:
    # Close the browser
    driver.quit()
'''
    
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    # Write the selenium code to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(selenium_code)
    
    print(f"Selenium test saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    create_selenium_test()