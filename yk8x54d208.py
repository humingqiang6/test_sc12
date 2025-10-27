from selenium import webdriver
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
