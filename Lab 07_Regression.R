
# R Lab 7:  Correlation and Regression
# PUBH 6625  
# Roheeni Saxena  
# October 13, 2024
  
  ---
  
#### Table of Contents ####
# 0. Preparation  
# A. Scatterplots  
# B. Correlation Coefficients  
# C. Coefficient of Determination \(R^2\)  
# D. Simple Linear Regression  

---
  
  ## 0: Preparation ####
    # - Dataset: We will use the `ToothGrowth` dataset, available by default in R.

        # Load and view the ToothGrowth dataset
        data(ToothGrowth)
        View(ToothGrowth)
---
  
  ## A: Creating Scatterplots in R ####
  
  ### A1: Creating Scatterplots in R
      # Scatterplot: Tooth length vs Dose
          plot(ToothGrowth$dose, ToothGrowth$len,
              main = "Scatterplot of Tooth Length vs Dose",
              xlab = "Dose (mg/day)", ylab = "Tooth Length",
              col = "blue", pch = 19)

      # Explanation:  
      # `plot()` creates a scatterplot.
      # `pch = 19` makes points solid circles.
      # `col = "blue"` changes point color.

      # Student Lab Work:  Creating Scatterplots in R
        # - Create a scatterplot comparing tooth length by supplement (`len` vs `supp`).  
          # Interpret: Does supplement type seem related to tooth length?
  
  ---
  
  ## B: Correlation Coefficients ####
  
      # Pearson's correlation: Tooth length vs Dose
          cor(ToothGrowth$len, ToothGrowth$dose, method = "pearson")

      # Explanation:  
      # `cor()` calculates the correlation.
      # Pearson’s correlation measures the linear relationship between two variables.

      # Student Lab Work: ####
        # Calculate Spearman’s correlation between tooth length and dose.  
          #Interpret: Is the correlation strong or weak?
  
  ---
  
  ## C: Coefficient of Determination \(R^2\) ####
  
      # Linear model: Tooth length vs Dose
          model <- lm(len ~ dose, data = ToothGrowth)

      # Extract R-squared
        summary(model)$r.squared

      # Explanation:  
      # `lm()` fits a linear model.
      # `summary()` extracts \(R^2\), showing how well the model explains the variance.

      # Student Lab Work:  
        # What does an \(R^2\) value close to 1 indicate?
  
  ---
  
  ## D: Simple Linear Regression ####
  
  ### D1: Performing Simple Linear Regression
  
      # Simple linear regression: Tooth length vs Dose
        model <- lm(len ~ dose, data = ToothGrowth)
        summary(model)

      # Explanation:  
      # Intercept: Predicted value of `len` when `dose = 0`.
      # Slope: Change in `len` for every 1 unit increase in `dose`.

  ### D2: Plotting the Regression Line

      # Scatterplot with regression line
        plot(ToothGrowth$dose, ToothGrowth$len)
        abline(model, col = "red")

      # Explanation:  
      # abline()` adds the regression line to the plot.

      # Student Lab Work:  
        # Perform a linear regression for tooth length vs supplement (`supp`).  
          # Interpret: Does supplement type significantly predict tooth length?
  
  
        
        
        
        
        
        
        
        
        