# PUBH 6625 - Non-Parametric Data Analysis Lab Script
# Roheeni Saxena
# November 2024

#### Table of Contents ####
# 0: Preparation
# A: Spearman Rank Correlation
# B: Wilcoxon Rank-Sum Test
# C: Wilcoxon Signed-Rank Test
# D: Kruskal-Wallis Test
# E: Practical Questions for Students

####********************
#### 0: Preparation ####
####********************

# Install and load any necessary packages
# install.packages("dplyr")
# library(dplyr)

####********************
#### A: Spearman Rank Correlation ####
####********************

# Overview: Measure the monotonic relationship between two continuous or ordinal variables.

# Example: Correlate health check frequency with symptom severity.

# 1. Create example data
health_check_frequency <- c(5, 3, 4, 2, 1)   # Frequency of health checks (ordinal)
symptom_severity <- c(2, 5, 3, 4, 1)         # Severity of symptoms (ranked)

# 2. Run the Spearman Rank Correlation
spearman_result <- cor.test(health_check_frequency, symptom_severity, method = "spearman")
spearman_result

# Explanation of R Code:
# - `cor.test()`: Function to compute the correlation.
# - `method = "spearman"`: Specifies that the Spearman rank correlation should be calculated.

# Example using native dataset: mtcars
# Correlate horsepower (hp) with miles per gallon (mpg)
spearman_mtcars <- cor.test(mtcars$hp, mtcars$mpg, method = "spearman")
spearman_mtcars

# Example Questions:
# - What is the null hypothesis for the Spearman Rank Correlation?
# - How do you interpret the correlation coefficient (rho)?
# - What does a significant p-value indicate about the relationship between health check frequency and symptom severity?

####********************
#### B: Wilcoxon Rank-Sum Test ####
####********************

# Overview: Compare two independent groups when data does not meet the assumptions for a t-test (e.g., non-normality).

# Example: Compare recovery times for patients undergoing two different treatments.

# 1. Create example data
new_treatment <- c(7, 5, 8, 6, 9)    # Recovery times for the new treatment
standard_treatment <- c(10, 12, 9, 8, 11)  # Recovery times for the standard treatment

# 2. Run the Wilcoxon Rank-Sum Test
wilcox_test_result <- wilcox.test(new_treatment, standard_treatment, alternative = "two.sided", paired = FALSE)
wilcox_test_result

# Explanation of R Code:
# - `wilcox.test()`: Function to conduct the Wilcoxon Rank-Sum Test.
# - `alternative = "two.sided"`: Specifies a two-tailed test to check for differences in medians.
# - `paired = FALSE`: Indicates that the data are independent.

# Example using native dataset: ToothGrowth
# Compare tooth length (len) between two supplement types (supp)
wilcox_toothgrowth <- wilcox.test(len ~ supp, data = ToothGrowth)
wilcox_toothgrowth

# Example Questions:
# - What is the null hypothesis for the Wilcoxon Rank-Sum Test?
# - How do you interpret the p-value obtained from this test?
# - If the p-value is less than 0.05, what conclusion can you draw about the recovery times?

####********************
#### C: Wilcoxon Signed-Rank Test ####
####********************

# Overview: Compare paired data, such as pre- and post-treatment measurements, when normality assumptions are not met.

# Example: Compare blood pressure before and after treatment.

# 1. Create example data
before_treatment <- c(140, 130, 135, 142, 150)  # Blood pressure before treatment
after_treatment <- c(132, 128, 133, 138, 145)   # Blood pressure after treatment

# 2. Run the Wilcoxon Signed-Rank Test
wilcox_signed_rank_result <- wilcox.test(before_treatment, after_treatment, alternative = "two.sided", paired = TRUE)
wilcox_signed_rank_result

# Explanation of R Code:
# - `wilcox.test()`: Function to conduct the Wilcoxon Signed-Rank Test.
# - `paired = TRUE`: Indicates that the data are paired, representing repeated measurements on the same individuals.

# Example Questions:
# - What is the null hypothesis for the Wilcoxon Signed-Rank Test?
# - How do you interpret the p-value?
# - What does a significant result tell us about the effect of the treatment?

####********************
#### D: Kruskal-Wallis Test ####
####********************

# Overview: Compare more than two independent groups when data does not meet ANOVA assumptions.

# Example: Compare patient satisfaction scores across three hospitals.

# 1. Create example data
hospital_A <- c(10, 12, 15)   # Patient satisfaction scores for Hospital A
hospital_B <- c(20, 25, 22)   # Patient satisfaction scores for Hospital B
hospital_C <- c(5, 7, 6)      # Patient satisfaction scores for Hospital C

# Combine data and create a group variable
satisfaction_scores <- c(hospital_A, hospital_B, hospital_C)
group <- factor(c(rep("A", length(hospital_A)), rep("B", length(hospital_B)), rep("C", length(hospital_C))))

# 2. Run the Kruskal-Wallis Test
kruskal_test_result <- kruskal.test(satisfaction_scores ~ group)
kruskal_test_result

# Explanation of R Code:
# - `kruskal.test()`: Function to conduct the Kruskal-Wallis Test.
# - `satisfaction_scores ~ group`: Formula indicating that satisfaction scores are grouped by hospital.

# Example using native dataset: iris
# Compare sepal length (Sepal.Length) across different species
kruskal_iris <- kruskal.test(Sepal.Length ~ Species, data = iris)
kruskal_iris

# Example Questions:
# - What is the null hypothesis for the Kruskal-Wallis Test?
# - How do you interpret the p-value?
# - If the p-value is significant, what further steps might you take?

####********************
#### E: Practical Questions and Self-Test ####
####********************

# Create a small dataset for practice
practice_data <- data.frame(
  Group = factor(rep(c("A", "B"), each = 5)),
  Score = c(8, 7, 9, 6, 10, 5, 4, 6, 3, 7)
)

# Run Wilcoxon Rank-Sum Test on practice data
practice_wilcox <- wilcox.test(Score ~ Group, data = practice_data)
practice_wilcox

# Example Self-Test Questions:
# - How would you interpret the p-value from this test?
# - What is the difference between paired and independent tests?
# - Which non-parametric test would you use for comparing more than two groups?

#### END OF LAB SCRIPT ####
