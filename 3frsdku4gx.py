# This file contains a filtered DataFrame
import pandas as pd

# Filtered DataFrame (Age > 30)
filtered_data = {'Name': {1: 'Bob', 3: 'David', 5: 'Frank', 7: 'Henry'}, 'Age': {1: 32, 3: 47, 5: 35, 7: 53}, 'City': {1: 'London', 3: 'Tokyo', 5: 'Berlin', 7: 'Madrid'}, 'Salary': {1: 65000, 3: 80000, 5: 70000, 7: 90000}}

# Convert back to DataFrame
df_from_file = pd.DataFrame(filtered_data)
print('Filtered DataFrame loaded from file:')
print(df_from_file)
