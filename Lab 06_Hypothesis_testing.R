
# R Lab 6
# Roheeni Saxena
# PUBH 6625
# September 24, 2025

##################################################
#### Table of Contents ####
# 0: Preparation 
# A: Hypothesis Testing
# A1. Using R for raw calculations of Z scores
# A2. Using R for raw calculations of T scores 
# A3. Using R to calculate two-tailed critical values
# A4. Using R to calculate two-tailed versus one-tailed P values
# A5. Using R to do a one-sample t test
# A6. Using R to do a two-sample t test
#################################################

####********************
#### 0: Preparation ####
####********************
    # Call Tooth Growth
      data(ToothGrowth)

    # Check Successful Call
      View(ToothGrowth)

####********************
#### A: Hypothesis Testing ####
####********************

#### A1. Using R for raw calculations of Z scores ####

    # CODE EXAMPLE ####
      # Define parameters
      # Population mean (μ) = 100
      # Sample mean (x̄) = 102
      # Population standard deviation (σ) = 15
      # Sample size (n) = 30
          z_score <- (102 - 100) / (15 / sqrt(30))  	# Calculate the z-score
	        p_value <- 2 * pnorm(-abs(z_score))       # Calculate the two-tailed p-value
	        print(p_value)                            		# Print the p-value for decision-making

      # CODE EXPLANATION ####
        # This code calculates z-score to compare sample mean with population mean, considering the sample size. 
	      # The p-value determines if we should reject the null hypothesis. 
	      # In this code, you are effectively using R as a calculator. 
	      # This is the simplest way to use R for hypothesis testing.
     
  # STUDENT LAB WORK ####                 
      # Now calculate the z score of a sample mean of 85 
        # Interpret that z score

      # Now calculate the z score of a sample mean of 110 
        # Interpret that z score
  
  
#### A2. Using R for raw calculations of T scores ####
            
    # CODE EXAMPLE####

      # Define parameters
      # Population mean (μ) = 100
      # Sample mean (x̄) = 102
      # Population standard deviation (σ) = 15
      # Sample size (n) = 30

		  # Performing a t-test for a small sample
		      t_score <- (102-100) / (15/ sqrt(30))
		      p_value_t <- 2 * pt(-abs(t_score), df = 29)
		      print(p_value_t) # P-value for small sample t-test

      # CODE EXPLANATION ####
        # t_score <- (102 - 100) / (15 / sqrt(30)):
            # This calculates the t-score (or t-statistic), which measures how far the sample mean (102) is from the population mean (100), relative to the estimated standard error.
            # Components:
                # 102: The sample mean (x̄).
                # 100: The population mean (μ).
                # 15: The sample standard deviation (s), which is used because the population standard deviation (σ) is unknown.
                # sqrt(30): The square root of the sample size (n = 30).
            # The result is the t-score, which quantifies how many standard errors the sample mean is from the population mean.
        # p_value_t <- 2 * pt(-abs(t_score), df = 29):
            # pt(): This function computes the cumulative probability for the t-distribution (similar to how pnorm() works for the normal distribution).
            # -abs(t_score): Since this is a two-tailed test, we use the absolute value of the t-score to capture both the upper and lower extremes. The negative sign ensures we’re measuring the left tail of the t-distribution.
            # df = 29: The degrees of freedom (df) are calculated as n - 1, which for a sample size of 30 gives df = 29.
            # 2 *: This multiplies the one-tailed p-value by 2 because we are conducting a two-tailed test (testing for differences in both directions).

          # The result is the p-value, which indicates the probability of obtaining a test statistic as extreme as the observed t-score under the null hypothesis.

		    # print(p_value_t):
            #This prints the calculated p-value, which will be used to determine whether to reject the null hypothesis. If the p-value is less than the significance level (e.g., 0.05), you would reject the null hypothesis.
           
           
  # STUDENT LAB WORK ####                 
      # Now calculate the t score of a sample mean of 95 
        # Interpret that t score

      # Now calculate the t score of a sample mean of 115
        # Interpret that t score
  
          
#### A3. Using R to calculate two-tailed critical values ####    
  
  # Sensitivity: The probability that a test correctly identifies individuals with the condition (True Positive Rate).
  # Specificity: The probability that a test correctly identifies individuals without the condition (True Negative Rate).
  # Importance: Crucial for assessing the accuracy of diagnostic tests in health sciences.
        
    # CODE EXAMPLE####
      # Calculate the critical value for a two-tailed test at α = 0.05
		      z_critical <- qnorm(1 - 0.05 / 2)
		      print(z_critical) # Critical value to compare with z-score
        
      # CODE EXPLANATION ####
        # qnorm(1 - 0.05 / 2):
            # qnorm(): This function returns the quantile (or critical value) for a given probability from the standard normal distribution (z-distribution).
		        # 1 - 0.05 / 2:
                # The significance level (α) is 0.05, and in a two-tailed test, we split this significance level between both tails of the distribution.
                # Dividing by 2 gives 0.025 for each tail.
                # Subtracting 0.025 from 1 gives 0.975, which represents the cumulative probability up to the critical value in a standard normal distribution.
            # Result: This gives the z-critical value that corresponds to a cumulative probability of 0.975. For a significance level of 0.05, this critical value is approximately 1.96.
        # print(z_critical):
            # This line prints the critical z-value (around 1.96), which is the threshold used to compare against the z-score calculated from your sample. 
		        # If the calculated z-score is greater than this critical value (or less than -1.96), you reject the null hypothesis in a two-tailed test.
		      
  # STUDENT LAB WORK  ####      
    # Calculate the critical value for a two-tailed test with alpha = 0.10

#### A4. Using R to calculate two-tailed versus one-tailed P values ####    
  
  # For a one-tailed test, only consider one direction of the effect, so the p-value is not doubled. 
  # For a two-tailed test, you consider both directions, so you double the p-value.
        
    # CODE EXAMPLE####
		      
		  # R Code Example for One-Tail Test:
  		    p_value_one_tail <- pnorm(z_score) # For a left-tailed test
		      
		  # OR
		      p_value_one_tail <- 1 - pnorm(z_score) # For a right-tailed test
		      
		  # R Code Example for Two-Tail Test:
		      p_value_two_tail <- 2 * pnorm(-abs(z_score))
		      
        
      # CODE EXPLANATION ####
        # pnorm(z_score): This function calculates the cumulative probability (area under the curve) to the left of the given z-score in a standard normal distribution.
            # For a left-tailed test, you are testing whether the sample mean is less than the population mean.
		        # The cumulative probability up to the z-score tells you the probability of obtaining a test statistic less than or equal to your observed value. This is the p-value for a left-tailed test.
		        # Example: If z_score = -1.96, pnorm(-1.96) gives the area to the left of the z-score, which is approximately 0.025.
		        
        # 1 - pnorm(z_score): This subtracts the cumulative probability from 1 to get the area to the right of the z-score.
            # For a right-tailed test, you are testing whether the sample mean is greater than the population mean.
		        # The p-value for a right-tailed test represents the probability of observing a value greater than the given z-score.
		        # Example: If z_score = 1.96, 1 - pnorm(1.96) gives the area to the right of the z-score, which is also approximately 0.025.
		        
		    # abs(z_score): The absolute value of the z-score ensures that we are considering both positive and negative extremes of the distribution (i.e., testing deviations in both directions).
		        # pnorm(-abs(z_score)): This computes the cumulative probability for the left tail of the distribution. By taking the negative absolute value, you get the probability of observing a value as extreme as the given z-score.
		        # 2 * pnorm(-abs(z_score)): In a two-tailed test, you need to account for both extremes (positive and negative). So, you multiply the one-tailed p-value by 2 to get the p-value for both tails.
		        # Example: If z_score = ±1.96, the p-value for the two-tailed test is 2 * pnorm(-1.96) ≈ 0.05.
	
  # STUDENT LAB WORK  ####      
    # Calculate the p value for a two-tailed test with alpha = 0.10
		      
		      
#### A5. Using R to do a one-sample t test ####    
		      
	# Here’s the code for performing a one-sample t-test on the ToothGrowth dataset in R. 
	# The ToothGrowth dataset is available in R by default and contains data about the effect of Vitamin C on tooth growth in guinea pigs. 
	# For the sake of this example, let’s assume you want to test whether the average tooth length (len column) is significantly different from a hypothesized value (say 20).
		      
    # CODE EXAMPLE####
		      
		  # R Code Example for a t-test
		    # Perform a one-sample t-test
		    # Test whether the mean tooth length is different from 20
		        t_test_result <- t.test(ToothGrowth$len, mu = 20)
		      
		    # Print the result of the t-test
		        print(t_test_result)
  	
      # CODE EXPLANATION ####
  		  # t.test(ToothGrowth$len, mu = 20) # performs the one-sample t-test where ToothGrowth$len is the data you're testing, and mu = 20 is the hypothesized mean.
        # The result will show the t-statistic, degrees of freedom, p-value, and confidence interval for the mean difference.
      
		# STUDENT LAB WORK  ####      
      # Do a t-test for a hypothetical mean of 5, using the length column of the ToothGrowth dataset

		        
#### A6. Using R to do a two-sample t test ####     
		        
	# You can perform a two-sample t-test using the ToothGrowth dataset.
	# The dataset contains information on tooth growth under two different supplement types (VC for Vitamin C and OJ for orange juice) and different dosages.
	# If you want to compare tooth growth between two different supplement groups, you can use a two-sample t-test.
	# Here’s how you can perform a two-sample t-test comparing tooth lengths between the two supplement groups (VC and OJ):
		          
   # CODE EXAMPLE####
		      
		  # R Code Example for a two-sample t-test
		    # Test whether the mean tooth length is different between the supplement groups 'VC' and 'OJ'
		        t_test_result <- t.test(len ~ supp, data = ToothGrowth)
		        
		    # Print the result of the t-test
		        print(t_test_result)
		    
      # CODE EXPLANATION ####
  		  # len ~ supp: This formula specifies that you are comparing tooth length (len) between the two supplement groups (supp), where supp has two levels: VC and OJ.
		    # t.test(len ~ supp, data = ToothGrowth) performs the two-sample t-test.
		    # The result will show the t-statistic, degrees of freedom, p-value, and confidence interval for the mean difference between the two groups.
		    # If you would like to test for equal variances between the groups (i.e., perform Welch's t-test vs. Student's t-test), you can use the var.equal argument like so:
		          
   # CODE EXAMPLE 2 - Equal Variances ####
		      
		  # R Code Example for a two-sample t-test with equal variance
		    # Test whether the mean tooth length is different between the supplement groups 'VC' and 'OJ' assuming equal variance
		        t_test_equal_var <- t.test(len ~ supp, data = ToothGrowth, var.equal = TRUE)
		        print(t_test_equal_var)
		        
		        
		# STUDENT LAB WORK  ####      
      # Interpret the results from your two sample t-test

		        