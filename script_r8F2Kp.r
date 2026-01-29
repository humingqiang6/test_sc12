# R Script: Load CSV and Print Summary Statistics

# Load the CSV file (replace 'data.csv' with your actual file path)
data <- read.csv("data.csv")

# Print summary statistics
cat("=== Summary Statistics ===\n")
print(summary(data))
