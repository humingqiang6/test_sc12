# R script to load CSV file and print summary statistics

# Load required library (if needed for additional functionality)
# library(readr)  # Alternative CSV loading function

# Load CSV file - you'll need to specify the correct path to your CSV file
# For this example, we'll use a placeholder name that you should replace
csv_file <- "data.csv"  # Replace with your actual CSV file path

# Load the data
data <- read.csv(csv_file)

# Print basic information about the dataset
cat("Dataset dimensions:", dim(data), "\n")
cat("Column names:", names(data), "\n\n")

# Print summary statistics
cat("Summary Statistics:\n")
print(summary(data))

# Print structure of the dataset
cat("\nDataset Structure:\n")
str(data)

# Print first few rows
cat("\nFirst 6 rows:\n")
print(head(data))