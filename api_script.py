#!/usr/bin/env python3
"""
A Python script that uses Requests to call a REST API.
This script will fetch data from a public API and display the results.
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def call_rest_api():
    """Call a REST API and return the response."""
    # Using JSONPlaceholder as a demo API
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error occurred while calling the API: {e}")
        return None

def save_script_to_random_file():
    """Save this script to a randomly named .py file."""
    # Get the current script content
    script_content = '''#!/usr/bin/env python3
"""
A Python script that uses Requests to call a REST API.
This script will fetch data from a public API and display the results.
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def call_rest_api():
    """Call a REST API and return the response."""
    # Using JSONPlaceholder as a demo API
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error occurred while calling the API: {e}")
        return None

def main():
    print("Calling REST API...")
    data = call_rest_api()
    
    if data:
        print("API Response:")
        print(json.dumps(data, indent=2))
        
        # Generate a random filename and save this script to it
        random_filename = generate_random_filename()
        with open(__file__, 'r') as original_file:
            script_content = original_file.read()
        
        with open(random_filename, 'w') as new_file:
            new_file.write(script_content)
        
        print(f"\\nThis script has been saved to: {random_filename}")

if __name__ == "__main__":
    main()
'''

    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the script content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"Script saved to: {random_filename}")

def main():
    print("Calling REST API...")
    data = call_rest_api()
    
    if data:
        print("API Response:")
        print(json.dumps(data, indent=2))
        
        # Generate a random filename and save this script to it
        random_filename = generate_random_filename()
        with open(__file__, 'r') as original_file:
            script_content = original_file.read()
        
        with open(random_filename, 'w') as new_file:
            new_file.write(script_content)
        
        print(f"\nThis script has been saved to: {random_filename}")

if __name__ == "__main__":
    main()