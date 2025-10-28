import pandas as pd
import random
import string

def main():
    # Create a sample DataFrame
    data = {
        'name': ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve', 'Frank'],
        'age': [25, 30, 35, 28, 32, 27],
        'city': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
        'salary': [50000, 60000, 70000, 55000, 65000, 58000]
    }
    df = pd.DataFrame(data)

    # Filter the DataFrame: people with age > 28
    filtered_df = df[df['age'] > 28]

    print("Original DataFrame:")
    print(df)
    print("\nFiltered DataFrame (age > 28):")
    print(filtered_df)

    # Generate a random filename
    random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

    # Save the filtered DataFrame to the randomly named file using proper serialization
    with open(random_filename, 'w') as f:
        f.write("# Filtered DataFrame saved to this file\n")
        f.write("import pandas as pd\n\n")
        f.write("data_dict = " + repr(filtered_df.to_dict()) + "\n")
        f.write("filtered_data = pd.DataFrame(data_dict)\n")
        f.write("print('Filtered data:')\n")
        f.write("print(filtered_data)\n")

    print(f"\nFiltered DataFrame saved to {random_filename}")

if __name__ == "__main__":
    main()