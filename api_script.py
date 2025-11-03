#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API
and save the response to a file.
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def call_rest_api(url):
    """Call a REST API and return the response"""
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error calling API: {e}")
        return None

def main():
    # Example API - JSONPlaceholder (a fake online REST API for testing)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    print(f"Calling API: {api_url}")
    data = call_rest_api(api_url)
    
    if data:
        print("API call successful!")
        print(f"Data received: {json.dumps(data, indent=2)}")
        
        # Generate a random filename
        random_filename = generate_random_filename()
        print(f"Saving data to randomly named file: {random_filename}")
        
        # Save the data to the randomly named file
        with open(random_filename, 'w') as f:
            f.write("# Randomly generated file containing API response\n")
            f.write("api_data = ")
            f.write(json.dumps(data, indent=2))
        
        print(f"Data successfully saved to {random_filename}")
    else:
        print("Failed to retrieve data from API")

if __name__ == "__main__":
    main()