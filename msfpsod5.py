import pandas as pd
import random

# Create a sample DataFrame
data = {
    'name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
    'age': [25, 30, 35, 28, 32],
    'city': ['New York', 'Los Angeles', 'Chicago', 'Houston', 'Phoenix']
}

df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)
print("\n")

# Filter the DataFrame (e.g., age > 30)
filtered_df = df[df['age'] > 30]

print("Filtered DataFrame (age > 30):")
print(filtered_df)

# Save the filtered DataFrame to a CSV file
output_filename = f"filtered_data_{random.randint(1000, 9999)}.csv"
filtered_df.to_csv(output_filename, index=False)
print(f"\nFiltered data saved to {output_filename}")
