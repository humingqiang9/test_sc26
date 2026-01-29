import pandas as pd
import random
import string


def generate_random_filename(length=8):
    """Generate a random .py filename."""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(length))
    return f"{random_name}.py"


def filter_and_save_dataframe(df, filter_condition, output_filename=None):
    """
    Filter a DataFrame based on a condition and save to a randomly named .py file.
    
    Args:
        df: pandas DataFrame to filter
        filter_condition: callable that returns boolean Series for filtering
        output_filename: optional specific filename (defaults to random)
    
    Returns:
        Path to the saved file
    """
    # Filter the DataFrame
    filtered_df = df[filter_condition(df)]
    
    # Generate random filename if not provided
    if output_filename is None:
        output_filename = generate_random_filename()
    
    # Create the content for the .py file
    content = f'''# Auto-generated Python script with filtered DataFrame
import pandas as pd

# Filtered DataFrame
filtered_df = pd.DataFrame({repr(filtered_df.to_dict(orient='list'))})

print(f"Filtered DataFrame shape: {filtered_df.shape}")
print(filtered_df)
'''
    
    # Save to the .py file
    with open(output_filename, 'w') as f:
        f.write(content)
    
    print(f"Filtered DataFrame saved to: {output_filename}")
    return output_filename


# Example usage
if __name__ == "__main__":
    # Create a sample DataFrame
    data = {
        'name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
        'age': [25, 30, 35, 28, 32],
        'score': [85, 92, 78, 88, 95]
    }
    df = pd.DataFrame(data)
    
    print("Original DataFrame:")
    print(df)
    print()
    
    # Filter condition: age > 28 and score > 80
    def filter_condition(df):
        return (df['age'] > 28) & (df['score'] > 80)
    
    # Filter and save to random .py file
    output_file = filter_and_save_dataframe(df, filter_condition)
    
    print(f"\nDataFrame filtered and saved to randomly named file: {output_file}")
