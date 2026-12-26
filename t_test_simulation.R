# Two-sample t-test for different sample sizes
# H0: mu1 = mu2 vs H1: mu1 != mu2

mu1 <- 0.3; sigma1 <- 0.5
mu2 <- 0.7; sigma2 <- 0.9

set.seed(123)

for (n in c(10, 50, 100)) {
  sample1 <- rnorm(n, mu1, sigma1)
  sample2 <- rnorm(n, mu2, sigma2)
  cat("\n--- n =", n, "---\n")
  print(t.test(sample1, sample2, alternative = "two.sided"))
}