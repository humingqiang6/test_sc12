# Load CSV file and print summary statistics
# This script loads a CSV file and prints summary statistics

# Load the CSV file
# Note: You'll need to specify the path to your CSV file
csv_file <- "your_data.csv"  # Replace with your actual file path
data <- read.csv(csv_file)

# Print basic summary statistics
print("Summary Statistics:")
print(summary(data))

# Print additional information about the dataset
print(paste("Dataset dimensions:", nrow(data), "rows and", ncol(data), "columns"))
print("Column names:")
print(names(data))

# Print structure of the dataset
print("Dataset structure:")
str(data)

# If the dataset has numeric columns, calculate means and standard deviations
numeric_cols <- sapply(data, is.numeric)
if(any(numeric_cols)) {
  print("Means for numeric columns:")
  print(sapply(data[numeric_cols], mean, na.rm = TRUE))
  
  print("Standard deviations for numeric columns:")
  print(sapply(data[numeric_cols], sd, na.rm = TRUE))
}