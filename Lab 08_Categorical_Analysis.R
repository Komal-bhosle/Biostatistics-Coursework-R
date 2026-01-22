# PUBH 6625 - Comparing Means Lab Script
# Roheeni Saxena
# October 2024

#### Table of Contents ####
# 0: Preparation
# A: T-Test Concepts and Application
# B: ANOVA Basics
# C: ANOVA Extensions
# D: Practical Questions for Students

####********************
#### 0: Preparation ####
####********************

# Load ToothGrowth dataset
data(ToothGrowth)

# View dataset for inspection
View(ToothGrowth)

# Install necessary packages if not already installed
# install.packages("dplyr")
# library(dplyr)

####********************
#### A: T-Test Concepts and Application ####
####********************

# Comparing Means with a T-Test: Independent Samples

# 1. Visualize and inspect data distribution for normality.
hist(ToothGrowth$len, main="Distribution of Tooth Lengths", xlab="Length", col="lightblue")

# 2. Conduct an Independent Samples T-Test on Tooth Length by Supplement type.
t_test_result <- t.test(len ~ supp, data=ToothGrowth, var.equal=TRUE)
t_test_result

# Example Questions:
# - What is the null hypothesis in this t-test?
# - Check if variances are equal using the var.test() function.
# - Based on p-value, can we conclude a significant difference?

# Check variances for assumptions
var_test <- var.test(len ~ supp, data=ToothGrowth)
var_test

# 3. Calculating Cohen's d for effect size

# Load the dplyr package for data manipulation
if(!require(dplyr)) install.packages("dplyr")
library(dplyr)

# Calculating Cohen's d for effect size
group_means <- ToothGrowth %>% 
  group_by(supp) %>% 
  summarize(mean = mean(len))

# Calculate pooled standard deviation
pooled_sd <- sqrt((var(ToothGrowth$len[ToothGrowth$supp == "VC"]) + 
                     var(ToothGrowth$len[ToothGrowth$supp == "OJ"])) / 2)

# Calculate Cohen's d
cohen_d <- (group_means$mean[1] - group_means$mean[2]) / pooled_sd
cohen_d

####********************
#### B: ANOVA Basics ####
####********************

# Perform a One-Way ANOVA on Tooth Length by Dosage
anova_result <- aov(len ~ dose, data=ToothGrowth)
summary(anova_result)

# Plot boxplots to visualize group spread by dosage
boxplot(len ~ dose, data=ToothGrowth, main="Tooth Length by Dosage",
        xlab="Dosage", ylab="Length", col="lightcoral")

# Example Questions:
# - What are the null and alternative hypotheses in this ANOVA?
# - Check if variances are equal across groups using bartlett.test().
# - Interpret the ANOVA summary results: Is there a significant difference?

# Test for homogeneity of variances
bartlett_test <- bartlett.test(len ~ dose, data=ToothGrowth)
bartlett_test

####********************
#### C: ANOVA Extensions ####
####********************

# Example: Two-Way ANOVA including Supplement type and Dosage
two_way_anova <- aov(len ~ dose * supp, data=ToothGrowth)
summary(two_way_anova)

# Example Questions:
# - What do the main effects of 'dose' and 'supp' tell us?
# - What does a significant interaction effect between dose and supp imply?
# - Plot the interaction effect using interaction.plot().

interaction.plot(ToothGrowth$dose, ToothGrowth$supp, ToothGrowth$len,
                 main="Interaction Plot: Dosage and Supplement",
                 xlab="Dosage", ylab="Tooth Length", col=c("blue", "red"))

# Convert dose to a factor to use it in ANOVA and Tukey's HSD
ToothGrowth$dose <- as.factor(ToothGrowth$dose)

# Perform the One-Way ANOVA again, now with dose as a factor
anova_result <- aov(len ~ dose, data=ToothGrowth)
summary(anova_result)

# Post-hoc analysis using Tukey HSD for pairwise comparisons
tukey_result <- TukeyHSD(anova_result)
tukey_result

# Example Question:
# - Based on Tukey HSD, which dosage groups differ significantly in Tooth Length?

####********************
#### D: Practical Questions and Self-Test ####
####********************

# Create a small dataset for additional practice
small_data <- data.frame(
  Group = rep(c("A", "B"), each=10),
  Value = c(rnorm(10, mean=70, sd=8), rnorm(10, mean=80, sd=8))
)

# View the small dataset
small_data

# T-test on small_data
t_test_small <- t.test(Value ~ Group, data=small_data, var.equal=TRUE)
t_test_small

# Example Self-Test Questions:
# - What is the p-value, and what does it indicate about group differences?
# - Calculate effect size for the difference between Group A and Group B.
# - How would these results change if sample sizes or variances differed?

#### END OF LAB SCRIPT ####
