# Filtered DataFrame saved to this file
import pandas as pd

data = [{'Name': 'Bob', 'Age': 30, 'City': 'London', 'Salary': 60000}, {'Name': 'Charlie', 'Age': 35, 'City': 'Paris', 'Salary': 70000}, {'Name': 'Eve', 'Age': 32, 'City': 'Sydney', 'Salary': 65000}, {'Name': 'Grace', 'Age': 31, 'City': 'Madrid', 'Salary': 68000}]
filtered_data = pd.DataFrame(data)
print('Filtered data has been loaded from this file')
print(filtered_data)
