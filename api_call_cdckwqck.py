import requests

# Example REST API call to JSONPlaceholder
url = "https://jsonplaceholder.typicode.com/posts/1"

try:
    response = requests.get(url, timeout=10)
    response.raise_for_status()
    
    data = response.json()
    print("API Response:")
    print(f"  ID: {data['id']}")
    print(f"  Title: {data['title']}")
    print(f"  Body: {data['body']}")
    print(f"  Status Code: {response.status_code}")
    
except requests.exceptions.RequestException as e:
    print(f"Error making API request: {e}")
