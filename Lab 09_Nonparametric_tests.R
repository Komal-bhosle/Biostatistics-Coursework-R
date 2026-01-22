# PUBH 6625 - Categorical Data Analysis Lab Script
# Roheeni Saxena
# November 2024

#### Table of Contents ####
# 0: Preparation
# A: Chi-Square Test of Independence
# B: Chi-Square Goodness-of-Fit Test
# C: Logistic Regression for Binary Outcome
# D: Practical Questions for Students

####********************
#### 0: Preparation ####
####********************

# Install and load any necessary packages
# install.packages("dplyr")
# library(dplyr)

####********************
#### A: Chi-Square Test of Independence ####
####********************

# Overview: Tests association between two categorical variables

# Example: Association between smoking status (Yes/No) and respiratory condition (Yes/No)

# 1. Create a contingency table with observed counts
table_data <- matrix(c(30, 20, 10, 40), ncol = 2, byrow = TRUE)
colnames(table_data) <- c("Yes", "No")
rownames(table_data) <- c("Smoker", "Non-Smoker")
table_data <- as.table(table_data)

# 2. Run Chi-Square Test of Independence
chi_sq_test <- chisq.test(table_data)
chi_sq_test

# Explanation of R Code:
# - matrix(c(30, 20, 10, 40), ncol = 2, byrow = TRUE): Creates a 2x2 matrix for observed frequencies.
# - chisq.test(table_data): Runs the Chi-Square test on the contingency table.

# Example Questions:
# - What is the null hypothesis in this test of independence?
# - How would you interpret the p-value?
# - If the p-value is less than 0.05, what can you conclude about the relationship between smoking and respiratory condition?

####********************
#### B: Chi-Square Goodness-of-Fit Test ####
####********************

# Overview: Tests if observed data matches a known or expected distribution

# Example: Comparing blood type distribution in a sample to known population distribution (40% O, 30% A, 20% B, 10% AB)

# 1. Define observed frequencies and expected proportions
observed <- c(50, 25, 15, 10)
expected_prop <- c(0.4, 0.3, 0.2, 0.1)

# 2. Calculate expected frequencies based on sample size
expected <- sum(observed) * expected_prop

# 3. Run Chi-Square Goodness-of-Fit Test
goodness_of_fit <- chisq.test(x = observed, p = expected_prop)
goodness_of_fit

# Explanation of R Code:
# - observed <- c(50, 25, 15, 10): Creates a vector of observed frequencies for each blood type.
# - expected_prop <- c(0.4, 0.3, 0.2, 0.1): Sets the expected proportions for each blood type.
# - chisq.test(x = observed, p = expected_prop): Tests if observed distribution matches the expected proportions.

# Example Questions:
# - What does a significant p-value in this test suggest about the observed vs. expected distribution?
# - If the p-value is greater than 0.05, what does that indicate about the blood type distribution in your sample?

####********************
#### C: Logistic Regression for Binary Outcome ####
####********************

# Overview: Models the probability of a binary outcome based on predictors

# Example: Predicting disease presence (1 = Yes, 0 = No) based on age and smoking status

# 1. Create a sample dataset with binary outcome and predictors
data <- data.frame(
  Disease = c(1, 0, 1, 0, 1, 0, 1, 1, 0, 0),
  Age = c(45, 34, 50, 29, 60, 33, 52, 46, 41, 39),
  Smoker = c(1, 0, 1, 0, 1, 0, 1, 1, 0, 0))

# 2. Fit logistic regression model to predict disease presence
log_model <- glm(Disease ~ Age + Smoker, family = binomial, data = data)
summary(log_model)

# Explanation of R Code:
# - data.frame(...): Creates a sample dataset with variables for disease status, age, and smoker status.
# - glm(Disease ~ Age + Smoker, family = binomial): Fits a logistic regression model with disease status as the outcome.
# - summary(log_model): Displays model coefficients and their significance.

# Example Questions:
# - What does the coefficient for Smoker indicate about the odds of disease?
# - How would you interpret the p-value for each predictor?
# - If the coefficient for Age is significant, how does age affect disease probability?

####********************
#### D: Practical Questions and Self-Test ####
####********************

# Create a small contingency table for practice
small_table <- matrix(c(12, 18, 8, 22), ncol = 2, byrow = TRUE)
colnames(small_table) <- c("Condition1", "Condition2")
rownames(small_table) <- c("Group1", "Group2")
small_table <- as.table(small_table)

# Chi-Square Test on small table
chi_sq_small <- chisq.test(small_table)
chi_sq_small

# Example Self-Test Questions:
# - How would you interpret the p-value from this test?
# - What does this test suggest about the association between groups and conditions?

#### END OF LAB SCRIPT ####
