#!/usr/bin/env python3
"""
PyMongo script to insert a document into a MongoDB collection.
"""

from pymongo import MongoClient

def main():
    # Connect to MongoDB (adjust the connection string as needed)
    client = MongoClient("mongodb://localhost:27017/")
    
    # Select database and collection
    db = client["test_database"]
    collection = db["test_collection"]
    
    # Create a document to insert
    document = {
        "name": "John Doe",
        "age": 30,
        "email": "john.doe@example.com",
        "skills": ["Python", "MongoDB", "PyMongo"]
    }
    
    # Insert the document
    result = collection.insert_one(document)
    
    print(f"Document inserted with ID: {result.inserted_id}")

if __name__ == "__main__":
    main()
