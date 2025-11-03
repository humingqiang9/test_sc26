# R script to create a scatter plot and save it to a file with a random name

# Generate random data
set.seed(123)  # For reproducible random results
n <- 100
x <- rnorm(n)
y <- rnorm(n)

# Create a random filename
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Create the plot
png(random_name, width = 800, height = 600)
plot(x, y, 
     main = "Scatter Plot of Random Data", 
     xlab = "X Values", 
     ylab = "Y Values",
     pch = 19,  # solid circles
     col = "blue",
     cex = 0.8)  # size of points
grid()  # Add grid lines
dev.off()  # Close the graphics device

cat("Scatter plot saved to:", random_name, "\n")