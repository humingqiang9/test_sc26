import pandas as pd
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return random_name + extension

def create_and_filter_dataframe():
    """Create a sample DataFrame and filter it."""
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
        'Age': [25, 32, 18, 47, 22, 35, 29, 53],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
        'Salary': [50000, 65000, 40000, 80000, 45000, 70000, 55000, 90000]
    }
    
    df = pd.DataFrame(data)
    
    # Filter the DataFrame: people older than 25 and salary greater than 50000
    filtered_df = df[(df['Age'] > 25) & (df['Salary'] > 50000)]
    
    return df, filtered_df

def save_filtered_to_random_file():
    """Create filtered DataFrame and save it to a randomly named .py file."""
    original_df, filtered_df = create_and_filter_dataframe()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Create content for the new file
    file_content = f'''# This file was randomly generated
# Filtered DataFrame results

import pandas as pd

# Original DataFrame
original_data = {original_df.to_dict()}

# Filtered DataFrame (Age > 25 and Salary > 50000)
filtered_data = {filtered_df.to_dict()}

original_df = pd.DataFrame(original_data)
filtered_df = pd.DataFrame(filtered_data)

print("Original DataFrame:")
print(original_df)
print("\\nFiltered DataFrame (Age > 25 and Salary > 50000):")
print(filtered_df)
'''
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(file_content)
    
    print(f"Filtered DataFrame saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    save_filtered_to_random_file()