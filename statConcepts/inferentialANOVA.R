## ANOVA ##
  # analysis of variance, used to study differences between two or more vectors. provides proof of existence of mean equality.

# one-way anova
  # clarifies if the data comes from the same population
    # assume each factor is randomly sample, independent, and from a normally distributed population, which equal variances.

# difference:
  # t-test on two vectors when small data
  # anova test on two vectors where large data

# hypotheses:
  # H0 (Null) hypothesis: the means between all groups are identical
  # H1 (True) hypothesis: at least one of all the means is different

# example in slide 42:
  # 48 rows, 3 variables (time, poison {1, 2, 3}, treatment {1, 2, 3})
path = "C:\\Users\\ASU\\Documents\\temporary file (0163)\\data science programming\\imported\\poisons.csv"
data = read.csv(path) %>%
select(-X) %>%
mutate(poison = factor(poison, ordered = TRUE))
# notice: mutate() is used to add or change a variable
glimpse(data)
# notice: glimpse() is used to print the contents of the dataframe (not as a table)

# H0 hypothesis: no difference in survival time average between groups
# H1 hypothesis: survival time average is different for at least one group

# step 1: check format of poison variable
levels(data $ poison)

# step 2: print summary statistic
data %>%
  group_by(poison) %>% # notice: group_by only works on factors
  summarise(
    countPoison = n(), # n() counts each group
    avgTime = mean(time, na.rm = TRUE), # na.rm means remove any null values, then find the average
    stddevTime = sd(time, na.rm = TRUE)
  )

# step 3: create a box plot (install ggplot2 package)
ggplot(data, aes(x = poison, y = time, fill = poison)) +
  geom_boxplot() +
  geom_jitter(shape = 15,
              color = "black",
              position = position_jitter(0.21)) +
  theme_classic()
# ggplot() takes the dataframe, and aes() which is the axes {x, y} and a filling {what variable is being }
# geom_jitter() is used to specify how the graph looks

# step 4: compute one-way anova test
anovaOne = aov(time~poison, data = data)
summary(anovaOne)
# since the p-value is 0.001, which is lower than 0.05, we reject the null hypothesis, meaning there is at least one different average among the groups.

# step 5: run a pairwise t-test