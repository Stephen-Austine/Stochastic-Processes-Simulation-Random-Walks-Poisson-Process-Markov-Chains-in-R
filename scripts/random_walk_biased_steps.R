# Set the number of steps you wish to simulate
n_steps <- 20

# Initialize the random walk
random_walk <- numeric(n_steps)
random_walk[1] <- 0  # Starting position

# Set the probability of stepping upword +1
p <- 0.5  # e.g 40% chance of stepping +1

# Generate random steps (-1 or +1) with probability p for +1 and q for -1
set.seed(123)  # For same results 
steps <- sample(c(1, -1), size = n_steps - 1, replace = TRUE, prob = c(p, 1 - p))

# Compute the random walk
for (i in 2:n_steps) {
  random_walk[i] <- random_walk[i - 1] + steps[i - 1]
}

# Plot 
plot(random_walk, type = "l", col = "darkcyan", main = "Random Walk for n=20 steps, p=1/3", 
     xlab = "Steps(time t)", ylab = "Position(Random Walk, Xt)")