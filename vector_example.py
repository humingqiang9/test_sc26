import random
import string
import json

def generate_random_filename(extension="json"):
    """Generate a random filename with the given extension."""
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"vector_data_{random_string}.{extension}"

def main():
    # Create a vector (list in Python) and add elements
    my_vector = []
    my_vector.append("Element 1")
    my_vector.append("Element 2")
    my_vector.append("Element 3")
    my_vector.append("Element 4")
    my_vector.append("Element 5")
    
    # Display the elements
    print("Vector elements:")
    for i, element in enumerate(my_vector):
        print(f"  {i}: {element}")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the vector to the file
    with open(random_filename, 'w') as file:
        json.dump({"elements": my_vector}, file, indent=2)
    
    print(f"Vector saved to file: {random_filename}")

if __name__ == "__main__":
    main()