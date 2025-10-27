csv_file <- "your_data.csv"
data <- read.csv(csv_file)
print("Summary Statistics:")
print(summary(data))
print(paste("Dataset dimensions:", nrow(data), "rows and", ncol(data), "columns"))
print("Column names:")
print(names(data))
print("Dataset structure:")
str(data)
numeric_cols <- sapply(data, is.numeric)
if(any(numeric_cols)) {
  print("Means for numeric columns:")
  print(sapply(data[numeric_cols], mean, na.rm = TRUE))
  print("Standard deviations for numeric columns:")
  print(sapply(data[numeric_cols], sd, na.rm = TRUE))
}
