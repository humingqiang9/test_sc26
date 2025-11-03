# Generated script with filtered DataFrame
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
print(f"\nAverage age: {df['Age'].mean()}")
print(f"Average salary: {df['Salary'].mean()}")
