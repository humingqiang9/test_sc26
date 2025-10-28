# Load CSV file and print summary statistics
# This script loads a CSV file and prints summary statistics

# Load the CSV file
# Note: You'll need to specify the correct file path for your CSV
csv_file <- read.csv("your_file.csv")

# Print basic summary statistics
print("Summary Statistics:")
print(summary(csv_file))

# Print structure of the data
print("Data Structure:")
print(str(csv_file))

# Print first few rows
print("First 6 rows:")
print(head(csv_file))

# Additional statistics for numeric columns
print("Means for numeric columns:")
print(sapply(csv_file, function(x) if(is.numeric(x)) mean(x, na.rm=TRUE) else NA))

print("Standard deviations for numeric columns:")
print(sapply(csv_file, function(x) if(is.numeric(x)) sd(x, na.rm=TRUE) else NA))