# R script to create a scatter plot and save it to a file

# Generate random data
set.seed(123)  # For reproducibility
x <- rnorm(100)
y <- rnorm(100)

# Create a scatter plot
plot(x, y, main="Scatter Plot", xlab="X-axis", ylab="Y-axis", pch=19, col="blue")

# Save the plot to a PNG file
png("scatter_plot_1762175779_26443.png")
plot(x, y, main="Scatter Plot", xlab="X-axis", ylab="Y-axis", pch=19, col="blue")
dev.off()

# Print confirmation
cat("Scatter plot saved to scatter_plot_1762175779_26443.png\n")