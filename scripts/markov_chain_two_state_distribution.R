# Define the matrix P
P <- matrix(c(0.6, 0.4, 
              0.3, 0.7),
            nrow = 2, byrow = TRUE)

# Compute P^3 using matrix multiplication
P_yr <- P 

print(P_yr)

v<-matrix(c(0.25, 0.75),
          nrow=1, byrow = TRUE)

vt<- v  %*% P_yr

print(vt)