import pymongo
from pymongo import MongoClient

# Connect to MongoDB (assuming local installation on default port 27017)
client = MongoClient('mongodb://localhost:27017/')

# Create or access a database
db = client['sample_database']

# Create or access a collection
collection = db['sample_collection']

# Create a sample document to insert
document = {
    'name': 'John Doe',
    'email': 'john.doe@example.com',
    'age': 30,
    'city': 'New York',
    'timestamp': '2023-01-01T00:00:00Z'
}

# Insert the document into the collection
result = collection.insert_one(document)

# Print the ID of the inserted document
print(f'Document inserted with ID: {result.inserted_id}')

# Verify the insertion by finding the document
found_document = collection.find_one({'_id': result.inserted_id})
print(f'Verified document: {found_document}')

# Close the connection
client.close()
