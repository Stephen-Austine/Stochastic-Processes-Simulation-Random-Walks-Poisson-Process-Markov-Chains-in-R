# Parameters
n_steps <- 40  # Number of steps
start_position <- 0  # Starting position

# Simulate random walk
set.seed(42)  # Setting a seed for reproducibility
steps <- sample(c(-1, 1), size = n_steps, replace = TRUE)  # Generate steps
positions <- cumsum(c(start_position, steps))  # Calculate positions

# Plot the random walk
plot(0:n_steps, positions, type = "l", col = "blue", lwd = 2,
     xlab = "Step", ylab = "Position",
     main = "1D Random Walk Simulation")
abline(h = 0, col = "red", lty = 2)  # Add a horizontal line at y=0
