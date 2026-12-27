## CHI SQUARE ##
  # used to determine if two categorical variables have a significant correlation.
    # two categorised variables from the same population.

# correlation
  # measures the relationship between two variables:
    # positive: (0, 1] -> the closer to one, there is a strong direct relation
    # negative: [-1, 0) -> the closer to negative one, there is a strong inverse relation
    # none: 0 -> no correlation whatsoever
  # usually works on quantitative data, but may work on qualitative ordinal data.

# using mtcars data from slide 54:
data = mtcars %>%
  select(-vs, -am, -carb)
# find the correlation between hp and mpg
cor(data $ hp, data $ mpg)

# find the correlation of all data
round(cor(data), digits = 2)
# notice: the diagonal is always going to be 1, because the correlation between a column and itself is always perfectly positively correlated
# notice: the resulting matrix is identical, therefore correlation between column A and B is the same as the correlation between column B and A

# example from slide 63:

# create a scatter plot
ggplot(data) +
  aes(x = hp, y = mpg) +
  geom_point(colour = "#0c4c8a") +
  theme_classic()
# alternate method: plot()
plot(data $ hp, data $ mpg)

# create a heatmap
corrplot(cor(data), method = "number", type = "lower")
# notice: method can take any of the following, [“circle”, “square”, “ellipse”, “number”, “shade”, “color”, “pie”]
# notice: type can take any of the following, [“upper”, “lower”, “full”]
