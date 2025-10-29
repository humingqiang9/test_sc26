import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_random_py_file():
    """Create a Python script that calls a REST API with a random filename"""
    # Content of the REST API script
    rest_api_script = '''import requests
import json

def call_rest_api():
    """
    This function calls a REST API and displays the response.
    """
    try:
        # Using JSONPlaceholder API as an example of a public test API
        url = "https://jsonplaceholder.typicode.com/posts/1"
        
        # Make a GET request to the API
        response = requests.get(url)
        
        # Check if the request was successful
        if response.status_code == 200:
            print("API call successful!")
            print("Response data:")
            print(json.dumps(response.json(), indent=2))
        else:
            print(f"API call failed with status code: {response.status_code}")
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    call_rest_api()
'''
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(rest_api_script)
    
    print(f"REST API script saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    create_random_py_file()