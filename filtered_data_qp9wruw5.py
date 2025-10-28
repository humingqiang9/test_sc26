# Filtered DataFrame saved to this file
import pandas as pd
import pickle

data_dict = {'name': {1: 'Bob', 2: 'Charlie', 4: 'Eve'}, 'age': {1: 30, 2: 35, 4: 32}, 'city': {1: 'London', 2: 'Paris', 4: 'Sydney'}, 'salary': {1: 60000, 2: 70000, 4: 65000}}
filtered_data = pd.DataFrame(data_dict)
print('Filtered data:')
print(filtered_data)
