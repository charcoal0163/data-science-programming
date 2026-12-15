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

## ONE-SAMPLE T-TEST ##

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

## TWO-SAMPLE T-TEST ##

# example from slide 29
set.seed(123)
noProm = rnorm(7, mean = 50000, sd = 50)
withProm = rnorm(7, mean = 50075, sd = 50)
t.test(noProm, withProm, var.equal = TRUE)
# notice: we use var.equal to specify that the variance is equal between the two vectors, which means the distribution is the same/normal
# notice: the p-value is 0.04606, and since 0.046 < 0.05, reject the null hypothesis (meaning, the averages are different)


# assignment
  # medical intervention
# scenario:
  # regular blood pressure is 120/80, where the systolic is 120, hypertension is any reading greater than 140/100, with a systolic of 140.
  # to test a new blood pressure medication, a sample size of 50 people were selected.
  # the pharmaceutical company wants to know how the medication affects a patient's blood pressure.

# hypotheses:
  # H0 (Null) Hypothesis: the means are similar - the medication does not affect a patient's blood pressure
  # H3 (True) Hypothesis: the means are dissimilar - the medication does affect a patient's blood pressure

# code (by rana dalbah)
set.seed(456)
noMedication = rnorm(50, mean = 119.5, sd = 60)
withMedication = rnorm(50, mean = 129.2, sd = 60)

t.test(noMedication, withMedication, var.equal = TRUE)

# analysis:
  # since the p-value is 0.5926, which is remarkably greater than 0.05, the true hypothesis is rejected.
  # We accept the null hypothesis, therefore the medication does not, in fact, affect a patient's blood pressure.
