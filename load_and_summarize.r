# Load a CSV file and print summary statistics
# This script reads a CSV file and displays summary statistics

# Load the CSV file (assuming the file is named 'data.csv' in the current directory)
# You can change the filename as needed
data <- read.csv("data.csv")

# Print the first few rows of the dataset
print("First 6 rows of the dataset:")
head(data)

# Print summary statistics for all columns
print("Summary statistics:")
summary(data)

# Print structure of the dataset
print("Dataset structure:")
str(data)

# Print dimensions of the dataset
print(paste("Dataset dimensions:", dim(data)[1], "rows and", dim(data)[2], "columns"))