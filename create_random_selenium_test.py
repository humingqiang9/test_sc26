import random
import string

def create_random_selenium_test_file():
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    # Selenium test code that opens Google
    selenium_test_code = '''from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
import time

def test_google():
    # Set up Chrome options
    chrome_options = Options()
    chrome_options.add_argument("--headless")  # Run in headless mode
    
    # Initialize the driver
    driver = webdriver.Chrome(options=chrome_options)
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait a bit to ensure the page loads
        time.sleep(2)
        
        # Verify we're on the Google page by checking the title
        assert "Google" in driver.title
        
        print("Selenium test passed! Opened Google successfully.")
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    test_google()
'''
    
    # Write the code to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(selenium_test_code)
    
    print(f"Created Selenium test file: {random_filename}")
    return random_filename

if __name__ == "__main__":
    create_random_selenium_test_file()