# This file was randomly generated
# Filtered DataFrame results

import pandas as pd

# Original DataFrame
original_data = {'Name': {0: 'Alice', 1: 'Bob', 2: 'Charlie', 3: 'David', 4: 'Eve', 5: 'Frank', 6: 'Grace', 7: 'Henry'}, 'Age': {0: 25, 1: 32, 2: 18, 3: 47, 4: 22, 5: 35, 6: 29, 7: 53}, 'City': {0: 'New York', 1: 'London', 2: 'Paris', 3: 'Tokyo', 4: 'Sydney', 5: 'Berlin', 6: 'Madrid', 7: 'Rome'}, 'Salary': {0: 50000, 1: 65000, 2: 40000, 3: 80000, 4: 45000, 5: 70000, 6: 55000, 7: 90000}}

# Filtered DataFrame (Age > 25 and Salary > 50000)
filtered_data = {'Name': {1: 'Bob', 3: 'David', 5: 'Frank', 6: 'Grace', 7: 'Henry'}, 'Age': {1: 32, 3: 47, 5: 35, 6: 29, 7: 53}, 'City': {1: 'London', 3: 'Tokyo', 5: 'Berlin', 6: 'Madrid', 7: 'Rome'}, 'Salary': {1: 65000, 3: 80000, 5: 70000, 6: 55000, 7: 90000}}

original_df = pd.DataFrame(original_data)
filtered_df = pd.DataFrame(filtered_data)

print("Original DataFrame:")
print(original_df)
print("\nFiltered DataFrame (Age > 25 and Salary > 50000):")
print(filtered_df)
