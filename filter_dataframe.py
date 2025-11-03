import pandas as pd
import random
import string
import os

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 22, 40, 33, 27],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Rome', 'Madrid'],
    'Salary': [50000, 60000, 70000, 55000, 45000, 80000, 65000, 58000]
}

df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)
print("\n")

# Filter the DataFrame: people older than 28
filtered_df = df[df['Age'] > 28]

print("Filtered DataFrame (Age > 28):")
print(filtered_df)

# Save the filtered DataFrame to a CSV file
filtered_df.to_csv('filtered_data.csv', index=False)
print("\nFiltered data saved to 'filtered_data.csv'")

# Generate a random filename for the Python script
random_filename = 'script_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Create the content for the new script
script_content = '''# Generated script with filtered DataFrame
import pandas as pd

# Data for the filtered DataFrame
data = {
    'Name': ['Bob', 'Charlie', 'Frank', 'Grace'],
    'Age': [30, 35, 40, 33],
    'City': ['London', 'Paris', 'Berlin', 'Rome'],
    'Salary': [60000, 70000, 80000, 65000]
}

df = pd.DataFrame(data)

print("Filtered DataFrame (Age > 28):")
print(df)

# Additional operations can be performed here
print(f"\\nAverage age: {df['Age'].mean()}")
print(f"Average salary: {df['Salary'].mean()}")
'''

# Save the script content to the randomly named file
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"\nScript saved with random name: {random_filename}")