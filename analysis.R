## ===========================================================
## Beginner R Data Analysis Project
## Topic: Does studying more and attending class help exam scores?
## Dataset: student_scores.csv (60 students, synthetic data)
## ===========================================================

## -------------------------------------------------
## 0. Setup: install/load packages
## -------------------------------------------------
# Run this once if you don't already have these packages:
# install.packages(c("ggplot2", "dplyr"))

library(ggplot2)
library(dplyr)

## -------------------------------------------------
## 1. Import the data
## -------------------------------------------------
# Set this to the folder where student_scores.csv lives
# setwd("path/to/student_project")

students <- read.csv("student_scores.csv", stringsAsFactors = FALSE)

## -------------------------------------------------
## 2. First look at the data
## -------------------------------------------------
head(students)        # first 6 rows
str(students)         # structure: column types
dim(students)         # rows x columns
summary(students)     # quick stats for each column

## -------------------------------------------------
## 3. Clean the data
## -------------------------------------------------
# The raw CSV has a few missing values (blank cells become NA)
colSums(is.na(students))

# For a beginner project, we'll just drop rows with missing values.
# (In a real project you might fill them in instead - see the README.)
students_clean <- na.omit(students)

cat("Rows before cleaning:", nrow(students), "\n")
cat("Rows after cleaning: ", nrow(students_clean), "\n")

## -------------------------------------------------
## 4. Descriptive statistics
## -------------------------------------------------
mean(students_clean$exam_score)
median(students_clean$exam_score)
sd(students_clean$exam_score)
range(students_clean$exam_score)

# Summary grouped by gender using dplyr
students_clean %>%
  group_by(gender) %>%
  summarise(
    avg_score = mean(exam_score),
    avg_hours = mean(study_hours),
    count     = n()
  )

## -------------------------------------------------
## 5. Visualizations
## -------------------------------------------------

# 5a. Histogram of exam scores
ggplot(students_clean, aes(x = exam_score)) +
  geom_histogram(binwidth = 5, fill = "steelblue", color = "white") +
  labs(title = "Distribution of Exam Scores",
       x = "Exam Score",
       y = "Number of Students")

# 5b. Scatter plot: study hours vs exam score
ggplot(students_clean, aes(x = study_hours, y = exam_score)) +
  geom_point(color = "darkorange", size = 2) +
  geom_smooth(method = "lm", se = FALSE, color = "black") +
  labs(title = "Study Hours vs Exam Score",
       x = "Study Hours per Week",
       y = "Exam Score")

# 5c. Boxplot: exam score by gender
ggplot(students_clean, aes(x = gender, y = exam_score, fill = gender)) +
  geom_boxplot() +
  labs(title = "Exam Score by Gender",
       x = "Gender",
       y = "Exam Score")

## -------------------------------------------------
## 6. Correlation
## -------------------------------------------------
cor(students_clean$study_hours, students_clean$exam_score)
cor(students_clean$attendance_pct, students_clean$exam_score)

## -------------------------------------------------
## 7. Simple linear regression
## -------------------------------------------------
model <- lm(exam_score ~ study_hours + attendance_pct, data = students_clean)
summary(model)

# Interpretation cheat sheet:
# - "Estimate" for study_hours = how many points the score rises
#   for each extra hour studied (holding attendance constant)
# - "Pr(>|t|)" < 0.05 usually means the effect is statistically significant

## -------------------------------------------------
## 8. Save a plot to a file (optional)
## -------------------------------------------------
ggsave("study_hours_vs_score.png",
       plot = last_plot(),
       width = 6, height = 4)

## -------------------------------------------------
## End of script - try changing binwidth, colors, or
## adding your own group_by() summaries!
## -------------------------------------------------
