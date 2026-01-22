# PUBH 6625 - Advanced Topics Lab Script
# Roheeni Saxena
# November 2024

#### Table of Contents ####
# 0: Preparation
# A: Generalized Linear Models (GLM)
# B: Time Series Analysis
# C: Survival Analysis
# D: Bayesian Inference
# E: Machine Learning
# F: Handling Missing Data
# G: Practical Questions for Students

####********************
#### 0: Preparation ####
####********************

# Install and load any necessary packages
install.packages(c("dplyr", "survival", "MASS", "LearnBayes", "caret", "mice"))
library(dplyr)
library(survival)
library(MASS)
library(LearnBayes)
library(caret)
library(mice)

####********************
#### A: Generalized Linear Models (GLM) ####
####********************

# Overview: Fit models for non-normal response variables (e.g., count, binary).

# Example 1: Poisson Regression (Count Data)
data(PlantGrowth)
model_poisson <- glm(weight ~ group, family = poisson(), data = PlantGrowth)
summary(model_poisson)

# Example 2: Logistic Regression (Binary Data)
mtcars$vs_factor <- as.factor(mtcars$vs) # Convert to binary factor
model_logit <- glm(vs_factor ~ hp + wt, family = binomial(), data = mtcars)
summary(model_logit)

# Example Questions and Answers:
# Q1: What is the role of the link function in a GLM?
# A1: The link function transforms the linear predictor (Xβ) to match the scale of the response variable. For example, the logit link in logistic regression ensures probabilities are between 0 and 1.

# Q2: How do you interpret the coefficients in the Poisson and logistic models?
# A2: 
# - Poisson: Coefficients represent the log change in the mean count for a one-unit increase in the predictor.
# - Logistic: Coefficients represent the log-odds of the outcome for a one-unit increase in the predictor.

####********************
#### B: Time Series Analysis ####
####********************

# Overview: Analyze patterns in time-dependent data.

# Example: Moving Average for Smoothing
set.seed(123)
flu_cases <- ts(rpois(36, lambda = 20), start = c(2021, 1), frequency = 12)
plot(flu_cases, main = "Monthly Flu Cases", ylab = "Number of Cases", xlab = "Time")

# Use stats::filter for time series data
flu_cases_ma <- stats::filter(flu_cases, rep(1/3, 3), sides = 2)
lines(flu_cases_ma, col = "red")

# Example Questions and Answers:
# Q1: What is the purpose of a moving average?
# A1: A moving average smooths short-term fluctuations in the data to reveal long-term trends or cycles.

# Q2: How would seasonality impact the analysis?
# A2: Seasonality introduces regular patterns (e.g., flu peaks in winter), requiring models to account for periodic fluctuations.

####********************
#### C: Survival Analysis ####
####********************

# Overview: Analyze time-to-event data with censoring.

# Example: Kaplan-Meier Survival Curve
time <- c(5, 10, 15, 20, 25, 30, 35)
status <- c(1, 1, 0, 1, 0, 1, 1) # 1 = event occurred, 0 = censored
surv_obj <- Surv(time, status)
fit <- survfit(surv_obj ~ 1)
plot(fit, main = "Survival Curve", xlab = "Time to Event", ylab = "Survival Probability")

# Example Questions and Answers:
# Q1: What is the difference between the survival and hazard functions?
# A1: The survival function represents the probability of surviving past a specific time. The hazard function gives the instantaneous rate of event occurrence at a specific time.

# Q2: How do you interpret a steep drop in the survival curve?
# A2: A steep drop indicates a high rate of events occurring in a short time.

####********************
#### D: Bayesian Inference ####
####********************

# Overview: Update prior beliefs using new data.
prior_alpha <- 2  # Prior successes
prior_beta <- 10  # Prior failures

# Observed data
successes <- 3
trials <- 50

# Update posterior parameters
posterior_alpha <- prior_alpha + successes
posterior_beta <- prior_beta + (trials - successes)

# Plot posterior distribution
curve(dbeta(x, posterior_alpha, posterior_beta), from = 0, to = 1, 
      main = "Posterior Distribution", 
      xlab = "Probability", ylab = "Density")

# Example Questions and Answers:
# Q1: What does the prior represent in Bayesian inference?
# A1: The prior represents initial beliefs or assumptions about a parameter before observing data.

# Q2: How does the posterior update with new data?
# A2: The posterior combines the prior with new data, providing updated beliefs based on observed evidence.

####********************
#### E: Machine Learning ####
####********************

# Overview: Supervised and unsupervised learning.

# Example 1: Decision Tree (Supervised Learning)
library(rpart)
model_tree <- rpart(Species ~ Sepal.Length + Sepal.Width, data = iris)
plot(model_tree)
text(model_tree)

# Example 2: K-Means Clustering (Unsupervised Learning)
set.seed(123)
iris_kmeans <- kmeans(iris[, -5], centers = 3)
table(iris_kmeans$cluster, iris$Species)

# Example Questions and Answers:
# Q1: What is the difference between supervised and unsupervised learning?
# A1: Supervised learning uses labeled data to predict outcomes (e.g., decision trees), while unsupervised learning finds patterns in unlabeled data (e.g., clustering).

# Q2: How would you evaluate the performance of a machine learning model?
# A2: Use metrics like accuracy, precision, recall, or adjusted Rand index for clustering.

####********************
#### F: Handling Missing Data ####
####********************

# Overview: Address missingness in datasets.

# Example 1: Complete Case Analysis
data("airquality")
airquality_complete <- na.omit(airquality)

# Example 2: Imputation
library(mice)
imputed_data <- mice(airquality, m = 5, method = "pmm", seed = 500)
airquality_imputed <- complete(imputed_data, 1)

# Example Questions and Answers:
# Q1: What is the difference between MCAR and MAR?
# A1: MCAR means data is missing entirely at random, while MAR means missingness depends on observed variables.

# Q2: Why might multiple imputation be preferred over single imputation?
# A2: Multiple imputation accounts for uncertainty in missing data by generating multiple plausible datasets and combining results.

####********************
#### G: Practical Questions for Students ####
####********************

# Practical Dataset
practice_data <- data.frame(
  Group = factor(rep(c("A", "B"), each = 10)),
  Score = c(rnorm(10, mean = 5), rnorm(10, mean = 7))
)

# Example Test: GLM on Practice Data
practice_glm <- glm(Score ~ Group, family = gaussian(), data = practice_data)
summary(practice_glm)

# Example Questions and Answers:
# Q1: How do you select the appropriate statistical method for a given dataset?
# A1: The choice depends on the type of response variable (e.g., continuous, binary), distribution, and study design.

# Q2: What are the assumptions behind GLMs, survival analysis, and machine learning techniques?
# A2: 
# - GLMs: Independence, correct link function, and distribution assumptions.
# - Survival Analysis: Non-informative censoring.
# - Machine Learning: Data representativeness, independence, and model-specific assumptions.

#### END OF LAB SCRIPT ####
