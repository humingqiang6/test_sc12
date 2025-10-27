# R script to create a scatter plot and save it with a random filename
# Generate some sample data
set.seed(42)  # For reproducible random results
n <- 100
x <- rnorm(n)
y <- 2*x + rnorm(n, sd=0.5)  # y is roughly 2 times x with some noise

# Create a random filename
random_string <- paste(sample(c(letters, LETTERS, 0:9), 10, replace=TRUE), collapse="")
filename <- paste0(random_string, ".png")

# Create the scatter plot
png(filename, width=800, height=600)
plot(x, y, 
     main="Scatter Plot", 
     xlab="X Values", 
     ylab="Y Values", 
     pch=19,  # solid circles
     col="blue",
     cex=0.8)  # size of points
abline(lm(y~x), col="red", lwd=2)  # Add regression line
dev.off()

cat("Scatter plot saved to:", filename, "\n")