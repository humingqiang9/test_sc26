from selenium import webdriver
from selenium.webdriver.common.by import By
import time

# Initialize the Chrome driver
driver = webdriver.Chrome()

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait for page to load
    time.sleep(3)
    
    # Print the title of the page
    print(f"Page title: {driver.title}")
    
    print("Successfully opened Google!")
    
finally:
    # Close the browser
    driver.quit()