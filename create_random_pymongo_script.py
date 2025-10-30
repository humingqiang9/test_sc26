#!/usr/bin/env python3
"""
Script that creates a PyMongo script with a random filename
"""

import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_pymongo_script():
    # PyMongo script content
    script_content = '''#!/usr/bin/env python3
\"\"\"
PyMongo script to insert a document into MongoDB
\"\"\"

from pymongo import MongoClient

def insert_document():
    # Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
    client = MongoClient('mongodb://localhost:27017/')
    
    # Create or connect to a database
    db = client['sample_database']
    
    # Create or connect to a collection
    collection = db['sample_collection']
    
    # Document to insert
    document = {
        "name": "John Doe",
        "email": "john.doe@example.com",
        "age": 30,
        "city": "New York",
        "timestamp": "2023-10-31"
    }
    
    # Insert the document
    result = collection.insert_one(document)
    
    print(f"Document inserted with ID: {result.inserted_id}")
    
    # Close the connection
    client.close()
    
    return result.inserted_id

if __name__ == "__main__":
    inserted_id = insert_document()
    print("Document insertion completed successfully!")
'''

    # Generate random filename
    random_filename = generate_random_filename()
    
    # Write the script content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"PyMongo script created with random filename: {random_filename}")
    return random_filename

if __name__ == "__main__":
    created_file = create_pymongo_script()
    print(f"Successfully created: {created_file}")