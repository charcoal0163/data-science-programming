# inferential statistics!

# t-test (aka. Student test)
  # one-sample t-test           [single random vector]
  # two-sample (paired) t-test  [two random vectors from the same sample group]

# assumption: both vectors are randomly sampled, and come from a normally distributed population
  # H0 (null) hypothesis - same as sample
  # H1/H3 (true) hypothesis - different from sample

# t.test(x, y = NULL, mu = 0, var.equal = FALSE)
  # parameters:
    # x: vector (one-sample t-test)
    # y: second vector (two-sample t-test)
    # mu: (actual) mean of population
    # var.equal: specifies if the variance of the two vectors are equal

# p-value is used to determine which hypothesis is accepted or rejected
  # if p-value is less than 0.05, null hypothesis is rejected, otherwise true hypothesis is rejected

# exercise from slide 23:
set.seed(952)
cookie = rnorm(30, mean = 9.99, sd = 0.04)
  # H0 hypothesis: average amount of sugar in a cookie is 10 grams
t.test(cookie, mu = 10)

# additional example:

# the recommended average amount of drinking water is six cups of water a day for an adult.
# if one drinks more than the recommended amount of water, they are taken for hospital for overhydration.
# you believe that in a certain city with a population of 3000, people are overhydrating,
# and if your assumption is true, you need a standardised hospital test for overhydration.

set.seed(123)
drinking = rnorm(30, mean = 5.97, sd = 0.04)
t.test(drinking, mu = 6)