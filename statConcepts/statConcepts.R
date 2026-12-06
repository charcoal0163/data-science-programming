# statistical concepts!

# descriptive statistics - describes the population and its data (certain, no room for error)
  # central tendency
    # mean - average
    # median - centre element after ordering
    # mode - highest frequency
  # measures of variability (spread)
    # standard deviation
    # variance
    # minimum variables
    # maximum variables

# inferential statistics - takes random samples of the population to infer properties from the data (uncertain, there is room for error)
  # one-sample t-test
  # two-sample (paired) t-test
  # ANOVA t-test
  # chi-square test
  # covariance

# correlations:
  # positively correlated (+): A increases, B increases (more speed, more distance)
  # negatively correlated (-): A increases, B decreases (more speed, less time)
  # not correlated (0): A and B are independent of each other (more speed, worse eyesight)

# types of data in statistics:
  # numerical
    # discrete - countable items (e.g. number of people)
    # continuous - uncountable measurements (e.g. temperature)
  # categorical (values can be separated into categories)
  # ordinal (naturally ordered values)

# using CardioGoodFitness csv file
path = "C:\\Users\\ASU\\Documents\\temporary file (0163)\\data science programming\\statConcepts\\CardioGoodFitness.csv"
data = read.csv(path)
print(head(data))

# install 'modeest' library to use the 'mfv' method - an initialism for 'most frequent value'
mostFrequentAge = mfv(data $ Age)