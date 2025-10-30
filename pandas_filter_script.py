import pandas as pd
import random
import string

def generate_random_filename(extension=".py"):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def filter_and_save_dataframe():
    """Create a sample DataFrame, filter it, and save to a randomly named .py file."""
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank', 'Grace', 'Henry'],
        'Age': [25, 32, 18, 47, 22, 35, 29, 53],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Rome', 'Madrid'],
        'Salary': [50000, 65000, 30000, 80000, 45000, 70000, 55000, 90000]
    }
    
    df = pd.DataFrame(data)
    print("Original DataFrame:")
    print(df)
    print("\n")
    
    # Filter the DataFrame (e.g., people older than 30)
    filtered_df = df[df['Age'] > 30]
    print("Filtered DataFrame (Age > 30):")
    print(filtered_df)
    print("\n")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Saving filtered DataFrame to: {random_filename}")
    
    # Save the filtered DataFrame to the randomly named .py file
    with open(random_filename, 'w') as file:
        file.write("# This file contains a filtered DataFrame\n")
        file.write("import pandas as pd\n\n")
        file.write("# Filtered DataFrame (Age > 30)\n")
        file.write(f"filtered_data = {filtered_df.to_dict()}\n\n")
        file.write("# Convert back to DataFrame\n")
        file.write("df_from_file = pd.DataFrame(filtered_data)\n")
        file.write("print('Filtered DataFrame loaded from file:')\n")
        file.write("print(df_from_file)\n")
    
    print(f"Successfully saved filtered DataFrame to {random_filename}")
    return random_filename

if __name__ == "__main__":
    filter_and_save_dataframe()