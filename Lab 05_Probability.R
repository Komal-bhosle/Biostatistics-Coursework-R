
# R Lab 5
# Roheeni Saxena
# PUBH 6625
# September 24, 2025

##################################################
#### Table of Contents ####
# 0: Preparation 
# A: Probabilities and Risk
# A1. Calculating Simple Probabilities 
# A2. Conditional Probability 
# A3. Sensitivity and Specificity
#################################################

####********************
#### 0: Preparation ####
####********************

    # Call Tooth Growth
      data(ToothGrowth)

    # Check Successful Call
      View(ToothGrowth)


####********************
#### A: Probabilities and Risk ####
####********************

#### A1. Calculating Simple Probabilities ####

      
    # CODE EXAMPLE ####
      # Calculate the probability of selecting a student with asthma
          favorable_outcomes <- 769  # Number of students with asthma
          total_outcomes <- 7769     # Total number of students
          probability_asthma <- favorable_outcomes / total_outcomes
            
            print(probability_asthma)

            
      # CODE EXPLANATION ####
        # favorable_outcomes: Represents the number of cases (students with asthma) where the event of interest occurs.
        # total_outcomes: Represents the total population under study (all students).
        # Code divides # of favorable outcomes by # of possible outcomes to compute the empirical probability.

     
  # STUDENT LAB WORK ####                 
  # Now calculate the probability of a person having any characteristic in the class 
      # (ie calculate the probability of a classmate wearing glasses = glasses wearers/total students)
  
  
            
#### A2. Conditional Probability ####
      
            
  # Conditional Probability: The probability of an event occurring given that another event has already occurred.
  # Formula: P(A∣B)=P(A∩B)/P(B)

            
    # CODE EXAMPLE####
      # Load the dplyr package for data manipulation
          library(dplyr)  
      
      # Calculate conditional probability: probability of having asthma given smoking
        # Joint probability: both asthma and smoking
          P_A_and_B <- 150 / 7769    
      
        # Marginal probability: smoking
          P_B <- 1291 / 7769         
      
        # Conditional probability: smoking
          P_A_given_B <- P_A_and_B / P_B
        
      # Look at your answer
          print(P_A_given_B)

          
      # CODE EXPLANATION ####
        # P_A_and_B: joint probability that a student has asthma AND smokes (proportion of the total population).
        # P_B: The marginal probability of a student being a smoker.
        # P_A_given_B: conditional probability that a student has asthma GIVEN they smoke, calculated by dividing the joint probability by the marginal probability.
           
           
  # STUDENT LAB WORK ####                 
    # Now make your own probability of a person having any characteristic in the class 
    # (i.e. calculate the probability of a classmate wearing glasses given that they are female
    
          
          
#### A3. Sensitivity and Specificity ####    
  
  # Sensitivity: The probability that a test correctly identifies individuals with the condition (True Positive Rate).
  # Specificity: The probability that a test correctly identifies individuals without the condition (True Negative Rate).
  # Importance: Crucial for assessing the accuracy of diagnostic tests in health sciences.
        
    # CODE EXAMPLE####
      # Install the "epitools" package for epidemiological analysis
          install.packages("epiR")
          install.packages("epitools")
          install.packages("Rtools")
          install.packages("survival")
          
        
      # Load the "epitools" package for epidemiological analysis
          library(epiR)
          library(epitools)
                  
      # Create a 2x2 table for a diagnostic test
          test_matrix <- matrix(c(42, 18, 74, 48), nrow = 2, byrow = TRUE)
          colnames(test_matrix) <- c("Positive", "Negative")
          rownames(test_matrix) <- c("Condition Present", "Condition Absent")
        
      # Calculate sensitivity, specificity, PPV, and NPV
          results <- epi.tests(test_matrix)
          print(results)
        
      # CODE EXPLANATION ####
          
        # library(epitools): loads the “epitools” package 
          
        # matrix(c(42, 18, 74, 48), nrow = 2, byrow = TRUE): creates a 2x2 matrix (table) where the data are filled in row-wise.
        # c(42, 18, 74, 48): This vector represents the four cells of the matrix, with
            # 42: True Positives (TP) - The test correctly identified 42 as having the condition
            # 18: False Positives (FP) - The test incorrectly identified 18 as having the condition when they do not 
            # 74: False Negatives (FN) - The test incorrectly identified 74 as not having the condition when they do
            # 48: True Negatives (TN) - The test correctly identified 48 as not having the condition
    
        # nrow = 2: This argument specifies that the matrix should have 2 rows.
        # byrow = TRUE: This argument indicates that the matrix should be filled by rows, meaning the data will be arranged in the matrix from left to right across each row.
        # colnames(test_matrix) <- c("Positive", "Negative"): names the columns of the matrix as "Positive" and "Negative," representing the test results.
        # rownames(test_matrix) <- c("Condition Present", "Condition Absent"): names the rows of the matrix as "Condition Present" and "Condition Absent,"
      
        # The resulting matrix (2x2 table) looks like this:
            # Positive  Negative
            # Condition Present       42        74
            # Condition Absent        18        48
      
        # This table now visually represents the distribution of true positives, false positives, false negatives, and true negatives.
      
        # epi.tests(test_matrix): takes the 2x2 table as input and calculates several epidemiological statistics:
            # Sensitivity (True Positive Rate): Measures proportion of actual positives correctly identified by the test (TP / (TP + FN)).
            # Specificity (True Negative Rate): Measures proportion of actual negatives correctly identified by the test (TN / (TN + FP)).
            # Positive Predictive Value (PPV): Measures proportion of positive test results that are true positives (TP / (TP + FP)).
            # Negative Predictive Value (NPV): Measures proportion of negative test results that are true negatives (TN / (TN + FN)).
      
        # print(results): This command outputs the results of the epi.tests() function to the console, allowing you to view the calculated sensitivity, specificity, PPV, NPV, and other related metrics.
      
  # STUDENT LAB WORK  ####      
    # What does the apparent prevalence MEAN in this example? Write a complete sentence
    # What does the true prevalence MEAN in this example? Write a complete sentence      
    # What does the sensitivity value MEAN in this example? Write a complete sentence
    # What does the specificity predictive value MEAN in this example? Write a complete sentence
    # What does the positive predictive value MEAN in this example? Write a complete sentence      
    # What does the negative predictive value MEAN in this example? Write a complete sentence                
          
    #Apparent prevalence (0.33, 95% CI: 0.26-0.40): 
          # The proportion of individuals who tested positive (both true and false positives) is estimated to be 33%, 
          # with a confidence interval suggesting the true value lies between 26% and 40%.
    # True prevalence (0.64, 95% CI: 0.56-0.71): 
          # The actual proportion of individuals with the outcome (regardless of test result) is estimated to be 64%, 
          # with a confidence interval indicating that the true prevalence likely falls between 56% and 71%.
    # Sensitivity (0.36, 95% CI: 0.27-0.46): 
          # The test correctly identifies 36% of individuals who truly have the outcome, 
          # with the confidence interval suggesting that the true sensitivity ranges from 27% to 46%.
    # Specificity (0.73, 95% CI: 0.60-0.83): 
          # The test correctly identifies 73% of individuals who do not have the outcome, 
          # with the true specificity likely between 60% and 83%.
    # Positive predictive value (0.70, 95% CI: 0.57-0.81): 
          # Among those who tested positive, 70% actually have the outcome, 
          # with the confidence interval suggesting that the true positive predictive value could be between 57% and 81%.
    # Negative predictive value (0.39, 95% CI: 0.31-0.49): 
          # Among those who tested negative, 39% truly do not have the outcome, 
          # with the true negative predictive value likely between 31% and 49%.
    # Positive likelihood ratio (1.33, 95% CI: 0.84-2.11): 
          # A positive test result increases the odds of having the outcome by 1.33 times, 
          # though this estimate is uncertain, as the confidence interval includes values that suggest a weak diagnostic value (0.84 to 2.11).
    # Negative likelihood ratio (0.88, 95% CI: 0.72-1.07): 
          # A negative test result decreases the odds of having the outcome by 12%, 
          # with the confidence interval suggesting the true value may range from a slight reduction in risk (0.72) to almost no reduction at all (1.07).
                
          