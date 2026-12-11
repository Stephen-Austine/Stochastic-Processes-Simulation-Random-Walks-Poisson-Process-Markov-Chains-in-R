# Define the matrix P
P <- matrix(c(1/4, 3/4, 0, 
              1/4, 0, 3/4, 
              0, 1/4, 3/4), 
            nrow = 3, byrow = TRUE)

# Compute P^3 using matrix multiplication
P_cubed <- P %*% P %*% P

# Print the result
print(P_cubed)