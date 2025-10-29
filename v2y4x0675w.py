import requests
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
