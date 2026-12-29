## visualisation (ggplot) ##
# steps a data scientist follows:
  # 1. define a research question
  # 2. collect, manipulate, and clean data
  # 3. explore the data
  # 4. communicate with audience
  # 5. deploy

# in ggplot2, a graph is composed of the following arguments:
  # data, aesthetic mapping, geometric object, statistical transformations, scales, coordinate system, position adjustments, faceting

# common objects
  # point, bar, line, histogram

# scatter plot:
ggplot(mtcars, aes(x = drat, y = mpg)) + geom_point()

# bar chart:
ggplot(mtcars, aes(x = factor(cyl))) + geom_bar(fill = "seagreen") + theme_classic()
# notice: change the cyl variable to a factor to categorise

# to change the colour of each bar:
ggplot(mtcars, aes(x = factor(cyl), fill = factor(cyl))) + geom_bar() + theme_classic()
# notice: use the fill parameter in aes to colour each bar differently

# parameters:
  # stat: type of formatting
  # alpha: density of colour (how transparent the colour is)
  # fill: colour of bar (use grDevices::colors())
  # size: size of the bar
