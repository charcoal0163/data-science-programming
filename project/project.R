# after importing readxl library

path = "C:\\Users\\Dalba\\OneDrive\\Desktop\\university\\20261\\dsp\\data.xlsx"
# notice! this path will only work on my device, download the document and copy the path from your own device before running this code
frame = read_excel(path)

# specify what variables we need for analysis
neededVariables = frame[, c("Age at enrollment",
                            "Previous qualification (grade)",
                            "Admission grade",
                            "Curricular units 1st sem (approved)",
                            "Curricular units 1st sem (grade)",
                            "Curricular units 2nd sem (approved)",
                            "Curricular units 2nd sem (grade)",
                            "Unemployment rate",
                            "Inflation rate")]

# create a summary of all required data
sumAge = as.numeric(summary(frame $ `Age at enrollment`))
sumQual = as.numeric(summary(frame $ `Previous qualification (grade)`))
sumAdmis = as.numeric(summary(frame $ `Admission grade`))
sumCurAp1 = as.numeric(summary(frame $ `Curricular units 1st sem (approved)`))
sumCurGrade1 = as.numeric(summary(frame $ `Curricular units 1st sem (grade)`))
sumCurAp2 = as.numeric(summary(frame $ `Curricular units 2nd sem (approved)`))
sumCurGrade2 = as.numeric(summary(frame $ `Curricular units 2nd sem (grade)`))
sumEmp = as.numeric(summary(frame $ `Unemployment rate`))
sumInf = as.numeric(summary(frame $ `Inflation rate`))

# find standard deviation of all required data
stddevAge = sd(frame $ `Age at enrollment`)
stddevQual = sd(frame $ `Previous qualification (grade)`)
stddevAdmis = sd(frame $ `Admission grade`)
stddevCurAp1 = sd(frame $ `Curricular units 1st sem (approved)`)
stddevCurGrade1 = sd(frame $ `Curricular units 1st sem (grade)`)
stddevCurAp2 = sd(frame $ `Curricular units 2nd sem (approved)`)
stddevCurGrade2 = sd(frame $ `Curricular units 2nd sem (grade)`)
stddevEmp = sd(frame $ `Unemployment rate`)
stddevInf = sd(frame $ `Inflation rate`)

# create a table of all information
final = rbind(
  "Measure" = c("Min", "1st Quan", "Median", "Mean", "3rd Quan", "Max", "Std. Dev."),
  "Age" = c(sumAge, stddevAge),
  "Qualifications (grade)" = c(sumQual, stddevQual),
  "Admission Grade" = c(sumAdmis, stddevAdmis),
  "C.U. 1 Sem (approved)" = c(sumCurAp1, stddevCurAp1),
  "C.U. 1 Sem (grade)" = c(sumCurGrade1, stddevCurGrade1),
  "C.U. 2 Sem (approved)" = c(sumCurAp2, stddevCurAp2),
  "C.U. 2 Sem (grade)" = c(sumCurGrade2, stddevCurGrade2),
  "Unemployment Rate" = c(sumEmp, stddevEmp),
  "Inflation Rate" = c(sumInf, stddevInf)
)

zscore = head(data.frame(scale(neededVariables)))

cor_matrix = round(cor(neededVariables), digits = 2)

final
zscore
cor_matrix

# frequency distributions for key categorical attributes
table(frame $ Target)
table(frame $ Gender)
table(frame $ `Tuition fees up to date`)
table(frame $ `Scholarship holder`)
table(frame $ Debtor)


# ANOVA 1: Admission grade by Target
data = read_excel(path) %>%
  mutate(Target = factor(Target, ordered = TRUE),
         Course = factor(Course))
glimpse(data)

data %>%
  group_by(Target) %>%
  summarise(count = n(),
            mean_value = mean(`Admission grade`, na.rm = TRUE),
            sd_value = sd(`Admission grade`, na.rm = TRUE))

ggplot(data, aes(x = Target, y = `Admission grade`, fill = Target)) +
  geom_boxplot() +
  geom_jitter(shape = 15, color = "steelblue") +
  theme_classic()

anova_1 <- aov(`Admission grade` ~ Target, data = data)
summary(anova_1)

# ANOVA 2: Admission grade by Course:
data %>%
  group_by(Course) %>%
  summarise(count = n(),
            mean_value = mean(`Admission grade`, na.rm = TRUE),
            sd_value = sd(`Admission grade`, na.rm = TRUE))

ggplot(data, aes(x = Course, y = `Admission grade`, fill = Course)) +
  geom_boxplot() +
  geom_jitter(shape = 15, color = "steelblue") +
  theme_classic()

anova_2 <- aov(`Admission grade` ~ Course, data = data)
summary(anova_2)

# ANOVA 3: Age at enrollment by Target
data %>%
  group_by(Target) %>%
  summarise(count = n(),
            mean_value = mean(`Age at enrollment`, na.rm = TRUE),
            sd_value = sd(`Age at enrollment`, na.rm = TRUE))

ggplot(data, aes(x = Target, y = `Age at enrollment`, fill = Target)) +
  geom_boxplot() +
  geom_jitter(shape = 15, color = "steelblue") +
  theme_classic()

anova_3 <- aov(`Age at enrollment` ~ Target, data = data)
summary(anova_3)

# Correlation:
data <- data %>%
  select(`Age at enrollment`,
         `Previous qualification (grade)`,
         `Admission grade`,
         `Curricular units 1st sem (approved)`,
         `Curricular units 1st sem (grade)`,
         `Curricular units 2nd sem (approved)`,
         `Curricular units 2nd sem (grade)`,
         `Unemployment rate`,
         `Inflation rate`)

# Correlation between two variables
cor(data $ `Previous qualification (grade)`, data $`Admission grade`)

# Correlation matrix
# round(cor(data), digits = 2)
# corrplot(cor_matrix, method = "color", type = "upper")


    # note: independent two-sample t-tests compare two unrelated groups, paired two-sample t-tests compare two related measurements from the same pairs #
## Independent Two-Sample T-Test
# 1: admission grade by scholarship holder
t.test(frame $ `Admission grade` ~ frame $ `Scholarship holder`, var.equal = TRUE)
  # H0 Hypothesis: the average admission grade for scholarship holders is the same for non-scholarship holders
  # H1 Hypothesis: the average admission grade for scholarship holders differs significantly from non-scholarship holders

# 2: admission grade by gender
t.test(frame $ `Admission grade` ~ frame $ Gender, var.equal = TRUE)
  # H0 Hypothesis: the average admission grade for males is the same for females
  # H1 Hypothesis: the average admission grade for males differs significantly from females

# 3: age at enrollment by gender
t.test(frame $ `Age at enrollment` ~ frame $ Gender, var.equal = TRUE)
  # H0 Hypothesis: the average age at enrollment for males and females is the same
  # H1 Hypothesis: the average age at enrollment is different for males and females

## Paired T-Test
# 1: curricular units for the first and second semesters (grade)
t.test(frame $ `Curricular units 1st sem (grade)`, frame $ `Curricular units 2nd sem (grade)`, paired = TRUE, var.equal = TRUE)
  # H0: the grades of curricular units for the first and second semesters are the same
  # H1: the grades of curricular units for the first and second semesters are different

# 2: curricular units for the first and second semesters (approved)
t.test(frame $ `Curricular units 1st sem (approved)`, frame $ `Curricular units 2nd sem (approved)`, paired = TRUE, var.equal = TRUE)
  # H0: the approved curricular units for the first and second semesters are the same
  # H1: the approved curricular units for the first and second semesters are different

# 3: curricular units for the first and second semesters (credited)
t.test(frame $ `Curricular units 1st sem (credited)`, frame $ `Curricular units 2nd sem (credited)`, paired = TRUE, var.equal = TRUE)
  # H0: the credited curricular units for the first and second semesters are the same
  # H1: the credited curricular units for the first and second semesters are different

# heatmap
  # used "col" parameter to change the colour scheme of the heatmap, "col.lim" to limit the range ([-1, -0.2) is all nonexistent)
corrplot(cor(data), method = "number", col = colorRampPalette(c("blue", "yellow", "red"))(200), is.corr = FALSE, transKeepSign = FALSE, col.lim = c(-0.2, 1))

# scatter plot
Target = factor(frame $ Target, levels = c("Dropout", "Graduate", "Enrolled"))

  # used "coord_cartesian" to eliminate [0, 10) in x-axis and y-axis, and and "scale_color_manual" to change the colour for each target value (dropout, graduate, enrolled)
ggplot(data, aes(
  x = `Curricular units 1st sem (grade)`,
  y = `Curricular units 2nd sem (grade)`,
  color = Target
)) +
  geom_point(size = 1.5) +
  coord_cartesian(xlim = c(10, NA), ylim = c(10, NA)) +
  scale_color_manual(values = c("#d7191c", "#fdae61", "#2b83ba")) +
  theme_minimal()
