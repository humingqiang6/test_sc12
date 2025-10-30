# DataFrame Filter Script

This project contains a Python script that demonstrates filtering a DataFrame using Pandas and saving the result to a randomly named .py file.

## Files

- `filter_script.py`: Main script that creates a sample DataFrame, filters it based on age (Age > 28), and saves the filtered data to a randomly named .py file.
- `filtered_data_*.py`: Generated file containing the filtered DataFrame as a dictionary and code to recreate it as a DataFrame.

## How it works

1. Creates a sample DataFrame with Name, Age, City, and Salary columns
2. Filters the DataFrame to include only rows where Age > 28
3. Saves the filtered DataFrame to a randomly named .py file (with format `filtered_data_XXXXXXXX.py`)
4. The generated file contains the filtered data as a dictionary and code to recreate it as a DataFrame

## Running the script

```bash
python filter_script.py
```

This will create a new randomly named .py file containing the filtered DataFrame.