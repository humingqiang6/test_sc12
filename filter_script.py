import pandas as pd
import random
import string

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def filter_and_save_dataframe():
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
        'Age': [25, 30, 35, 28, 22],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney'],
        'Salary': [50000, 60000, 70000, 55000, 45000]
    }
    df = pd.DataFrame(data)
    
    # Filter the DataFrame (e.g., people older than 25)
    filtered_df = df[df['Age'] > 25]
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the filtered DataFrame to the randomly named .py file
    with open(random_filename, 'w') as f:
        f.write("# Filtered DataFrame saved to this file\n")
        f.write("import pandas as pd\n\n")
        f.write("# Data for the filtered DataFrame:\n")
        f.write(f"filtered_data = {filtered_df.to_dict(orient='records')}\n\n")
        f.write("# Convert to DataFrame\n")
        f.write("df_filtered = pd.DataFrame(filtered_data)\n\n")
        f.write("print('Filtered DataFrame:')\n")
        f.write("print(df_filtered)\n")
    
    print(f"Filtered DataFrame saved to {random_filename}")
    print("Filtered DataFrame:")
    print(filtered_df)
    
    return random_filename

if __name__ == "__main__":
    filter_and_save_dataframe()