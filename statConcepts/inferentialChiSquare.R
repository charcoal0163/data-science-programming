## CHI SQAURE ##
  # used to determine if two categorical variables have a significant correlation.
    # two categorised variables from the same population.

# chi square test requires contingency table as a matrix
# goal of chi square: predicts the response variables based on one or more predictors (features)

# example from powerpoint slide 72:
  # predict if there is a relation between taking the drug and improving
  # notice: since the data is categorical, not numeric, we cannot use the correlation method, instead use chi square

# H0 (Null) Hypothesis: the two variables are independent
# H1 (True) Hypothesis: the two variables are dependent on one another
  # if the p-value is less than 0.05, reject the null hypothesis
  # if the p-value is greater than 0.05, reject the true hypothesis

path = "C:\\Users\\ASU\\Documents\\temporary file (0163)\\data science programming\\imported\\treatment.csv"
data = read.csv(path)
table(data $ treatment, data $ improvement)
chisq.test(data $ treatment, data $ improvement, correct = FALSE)
# notice: 'correct' parameter is regarding yates' continuity correction

# given the following data, apply chi square
id = c(1:8)
courseTaken = c('Y', 'Y', 'N', 'Y', 'N', 'N', 'Y', 'Y')
pass = c('P', 'F', 'F', 'P', 'F', 'P', 'P', 'F')

frame = data.frame(id, courseTaken, pass)
chisq.test(frame $ courseTaken, frame $ pass, correct = FALSE)
# since p-value is greater than 0.05, reject true hypothesis

# in exam, we will be given the table, if categorical data, apply chi square, then find the p-value and define the hypotheses, then analyse the result

# given the following data, apply chi square
idII = c(1:8)
courseTakenII = c('Y', 'Y', 'N', 'Y', 'N', 'N', 'Y', 'Y')
passII = c(75, 60, 40, 80, 48, 60, 70, 60)

# categorise passII values
for(i in 1:length(passII)){
  if(passII[i] >= 50){
    passII[i] = 'P'
  }else{
    passII[i] = 'F'
  }
}

second = data.frame(idII, courseTakenII, passII)
chisq.test(second $ courseTakenII, second $ passII, correct = FALSE)