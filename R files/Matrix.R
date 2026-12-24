A <- matrix(c(2, 1,
              5, 3), nrow = 2, byrow = TRUE)#byrow determines the way the matrix is filled

b <- c(1, 2)

x <- solve(A) %*% b
print(x)
