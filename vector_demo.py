import random
import string
import time

def generate_random_filename():
    """Generate a random filename with timestamp"""
    timestamp = int(time.time())
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=6))
    return f"vector_output_{timestamp}_{random_string}.txt"

def main():
    # Create a list (vector equivalent in Python) and add elements
    my_vector = []
    my_vector.append("Hello")
    my_vector.append("Rust")
    my_vector.append("Vector")
    my_vector.append("Demo")
    my_vector.append("!")
    
    # Print the elements
    print("Vector elements:")
    for i, element in enumerate(my_vector):
        print(f"  {i}: {element}")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the vector elements to the file
    with open(random_filename, 'w') as file:
        file.write("Vector elements:\n")
        for i, element in enumerate(my_vector):
            file.write(f"  {i}: {element}\n")
    
    print(f"\nVector saved to file: {random_filename}")

if __name__ == "__main__":
    main()