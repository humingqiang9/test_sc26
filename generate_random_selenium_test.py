import random
import string
import os

# Selenium test content
selenium_test_code = '''from selenium import webdriver
from selenium.webdriver.common.by import By
import time
import random
import string

def run_selenium_test():
    # Initialize the Chrome driver
    driver = webdriver.Chrome()
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait for page to load
        time.sleep(2)
        
        # Verify we're on the Google page by checking the title
        assert "Google" in driver.title
        
        print("Successfully opened Google!")
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    run_selenium_test()
'''

# Generate a random filename with 10 random characters
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
full_path = os.path.join('/workspace', random_filename)

# Write the selenium test to the randomly named file
with open(full_path, 'w') as f:
    f.write(selenium_test_code)

print(f"Selenium test saved to: {full_path}")