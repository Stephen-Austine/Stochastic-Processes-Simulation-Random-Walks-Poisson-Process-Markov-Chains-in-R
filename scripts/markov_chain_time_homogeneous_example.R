# Define the matrix P
P <- matrix(c(0.3, 0.5, 0.2, 
              0.1, 0.6, 0.3, 
              0.1, 0.1, 0.8), 
            nrow = 3, byrow = TRUE)

# Compute P^3 using matrix multiplication
P_cubed <- P %*% P %*% P

# Print the result
print(P_cubed)
