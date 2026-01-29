# R Script to Load CSV and Print Summary Statistics

# Set the path to your CSV file
csv_file_path <- "data.csv"

# Load the CSV file into a data frame
data <- read.csv(csv_file_path, header = TRUE, stringsAsFactors = FALSE)

# Print basic summary statistics
cat("=== Dataset Summary ===\n")
print(summary(data))

cat("\n=== Structure of Dataset ===\n")
print(str(data))

cat("\n=== Dimension of Dataset ===\n")
print(paste("Rows:", nrow(data), "| Columns:", ncol(data)))

cat("\n=== Column Names ===\n")
print(names(data))

cat("\n=== First 6 Rows ===\n")
print(head(data, 6))
