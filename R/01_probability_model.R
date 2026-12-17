# Approximation for populations in the paper (all three small prizes allocated).
S <- 86400
Fdist <- function(k) ((2*k+1)*S-k*(k+1))/S^2
moments <- function(n,q=Fdist(4)){
  p <- 1/S
  a <- (1-q)^n
  b <- n*p*(1-q)^(n-1)
  z <- (1-p)^n
  weights <- c(a,z-a,b,1-z-b)
  costs <- c(3,13,103,113)
  mu <- sum(weights*costs)
  c(mean=mu,sd=sqrt(sum(weights*(costs-mu)^2)))
}
