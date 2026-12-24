bisection <- function(f, a, b, tol) {


  sols <- c()

  while ((b - a) > tol) {
    m <- (a + b) / 2
    m_hist <- c(sols, m)

    if (f(a) * f(m) <= 0) {
      b <- m
    } else {
      a <- m
    }
  }

  return(m_hist)
}
f <- function(x) x^2 - 2
approxs <- bisection(f, 1, 2, tol = 1e-4)
root_approx <- approxs(m_hist, 1)
print(root_approx)

x <- seq(1, 2, length.out = 400)
plot(x, f(x), type = "l", lwd = 2,
     main = "f(x) = x^2 - 2 and bisection approximation",
     xlab = "x", ylab = "f(x)")
abline(h = 0, lty = 2)
points(root_approx, 0, pch = 19, col = "red")
grid()