
# R Lab 4
# Roheeni Saxena
# PUBH 6625
# September 17, 2025

##################################################
#### Table of Contents ####
# 0: Preparation 
# A: Data Visualizations
# A1: Histograms
# A2: Simulated Normal Distribution
# A3: Calculating Z scores 1
# A4: Calculating Z scores 2
# A5: Demonstrate the CLT
# A6: Make a Proportion
# A7: Standardizing Tooth Lengths for comparison
# A8: Calculate Z scores for PSQI
#################################################

####********************
#### 0: Preparation ####
####********************

# Install Knitr and Rmarkdown
#install.packages("knitr")
#install.packages("rmarkdown")

# Call Knitr + Rmarkdown
#library(knitr)
#library(rmarkdown)

# Call Tooth Growth
data(ToothGrowth)

# Check Sucessful Call
View(ToothGrowth)


  plot(ToothGrowth$len, type="o", main="Time Plot of Tooth Length", xlab="Observation", ylab="Length")

####********************
#### A: Relative Location and Distributions ####
####********************

#### A1. Histograms ####
  
  # Visualize the distribution of ToothGrowth data
  hist(ToothGrowth$len, main="Distribution of Tooth Length", xlab="Tooth Length", col="skyblue")
  
    # hist(): This function generates a histogram.
    # ToothGrowth$len: The data plotted, in this case, the len variable from ToothGrowth dataset.
    # main="Histogram of Tooth Length": Sets the title of the graph.
    # xlab="Length": Labels the X-axis as "Length."
    # col="blue": Changes the color of the bars to blue.

  # Now make your own histogram of any OTHER column in the Tooth Growth Dataset
  # Change the appropriate labels 
  # Add any missing labels
  # Make the plot any color other than blue 

  
#### A2. Simulated Normal Distribution ####
  
  norm_data <- rnorm(1000, mean=mean(ToothGrowth$len), sd=sd(ToothGrowth$len))
  hist(norm_data, main="Simulated Normal Distribution", 
       xlab="Values", col="lightgreen", freq=FALSE)
  curve(dnorm(x, mean=mean(norm_data), sd=sd(norm_data)), 
        add=TRUE, col="darkgreen")
  
        #norm_data <- rnorm(1000, mean=mean(ToothGrowth$len), sd=sd(ToothGrowth$len)): generates a simulated dataset (norm_data) of 1,000 rando
        # rnorm(1000, mean=mean(ToothGrowth$len), sd=sd(ToothGrowth$len)):
        # 1000: Specifies the number of random values to generate (in this case, 1,000 values).
        # mean=mean(ToothGrowth$len): sets mean of normal distribution to the mean of the len variable
        # sd=sd(ToothGrowth$len): sets the standard deviation of distribution to the sd of the len variable
        # hist(norm_data, main="Simulated Normal Distribution", xlab="Values", col="lightgreen", freq=FALSE): creates a histogram of the simulated normal data (norm_data).
        # main="Simulated Normal Distribution": sets main title of histogram to "Simulated Normal Distribution".
        # xlab="Values": Labels the x-axis as "Values".
        # col="lightgreen": Colors the bars of the histogram in light green.
        # freq=FALSE: Plots the histogram using density instead of frequency. This means the y-axis will represent the density (or probability) rather than the count of values in each bin..
        # curve(dnorm(x, mean=mean(norm_data), sd=sd(norm_data)), add=TRUE, col="darkgreen"): overlays normal distribution curve on the histogram
        # dnorm(x, mean=mean(norm_data), sd=sd(norm_data)): creates a normal density function using the mean and sd of the data, x represents the variable along the x-axis
        # add=TRUE: add curve to the existing histogram rather than creating a new plot
        # col="darkgreen": make curve dark green to distinguish it from the histogram bars
  
    # Now make your own simulated normal distibutions with different numbers of samples
    # Now make your own simulated normal distibutions with another column in the Tooth Growth dataset
    # Add any missing labels
    # Make the plot any color other than blue 
  
#### A3. Demonstrate the CLT ####    
  
  # Demonstrate CLT by taking repeated samples
    set.seed(123)
    sample_means <- replicate(1000, mean(sample(ToothGrowth$len, 10)))
    hist(sample_means, main="Sampling Distribution of the Mean", 
         col="lightblue", freq=FALSE)
    curve(dnorm(x, mean=mean(sample_means), sd=sd(sample_means)), 
          add=TRUE, col="blue")

        # set.seed(123): setting the seed ensures that when you or someone else runs this code, the exact same random numbers are generated, leading to consistent results every time.
        # sample(ToothGrowth$len, 10): takes random sample of 10 observations from len column
        # mean(sample(ToothGrowth$len, 10)): mean of 10 randomly selected tooth lengths calculated
        # replicate(1000, ...): repeats this sampling and mean calculation 1,000 times, making a vector sample_means containing 1,000 sample means.
        # replicate(1000, ...): The replicate() function repeats this sampling and mean calculation 1,000 times. The result is a vector sample_means containing 1,000 sample means.
        # sample_means <-: Assigns vector of 1,000 sample means to the variable sample_means.
        # hist(sample_means): Generates the histogram of the sample_means vector.
        # main="Sampling Distribution of the Mean": Sets the main title of the histogram to "Sampling Distribution of the Mean".
        # col="lightblue": makes bars of the histogram light blue for visual clarity.
        # freq=FALSE: plots histogram as a density plot instead of a frequency plot. 
        # This means the y-axis will represent the density (probability) rather than the count of sample means in each bin.
        # curve(dnorm(x, mean=mean(sample_means), sd=sd(sample_means))):
        # dnorm(x, mean=mean(sample_means), sd=sd(sample_means)): Generates a normal density function with the same mean and standard deviation as the sample_means data. The dnorm() function creates the y-values of a normal distribution for a given x-value.
        # mean=mean(sample_means): Uses the mean of the 1,000 sample means as the mean of the normal distribution.
        # sd=sd(sample_means): Uses the standard deviation of the 1,000 sample means as the standard deviation of the normal distribution
        # add=TRUE: Adds this curve to the existing histogram rather than creating a new plot.
        # col="blue": Colors the normal curve blue to distinguish it from the histogram.
  
    # Now try different numbers of samples - do they ALL make a normal distribution?
    # What happens if you replicate the sampling <30 times?
    # What about just slightly more than 30 samples?
    # Why is this what you observe?
    
#### A4. Make a Proportion ####    
    
  # Calculate the proportion of tooth lengths greater than 20
    prop <- mean(ToothGrowth$len > 20)
    prop
    
        # > 20: This comparison checks whether each value in the len column is greater than 20. The result is a logical vector where
        # TRUE indicates that the tooth length is greater than 20.
        # FALSE indicates that the tooth length is 20 or less.
        # Example: If ToothGrowth$len contains the values 18, 22, 15, 21, the result of ToothGrowth$len > 20 would be FALSE, TRUE, FALSE, TRUE.
    
    # Now make proportions for all of the other columns in tooth growth
    # What are these proportions telling us?
  
#### A5. Calculating Z Scores 1 ####  
  
  z_scores <- scale(ToothGrowth$len)
  head(z_scores)
  View(z_scores)
  
        # scale(): The scale() function standardizes the data by subtracting the mean of the len column and dividing by its standard deviation, converting the raw tooth length measurements into z-scores. It’s a shortcut for making data into z-scores.
        # z_scores <-: Assigns the result (the z-scores) to the variable z_scores, which is now a standardized version of the tooth length data.
        # head(z_scores): displays the first 6 elements from the z-scores vector that you made.

    # What did this code accomplish?
    # What should be the mean of z_scores? Check the mean to make sure it is correct
    # What should be the standard deviation of z_scores? Check the SD to ensure it is correct
  
#### A6. Calculating Z Scores 2 ####    

   #Example of comparing two datasets using z-scores
  
    z1 <- scale(ToothGrowth$len)
    z2 <- scale(rnorm(60, mean=15, sd=5))
    summary(z1)
    summary(z2)
  
        #scale(): The scale() function standardizes the len data by subtracting the mean of the len column and dividing by its standard deviation. This process converts the raw tooth length measurements into z-scores.
        # z1 <-: Assigns the resulting z-scores to the variable z1.
        # summary(z1): gives a statistical summary of the z-scores in z1, including the minimum, 1st quartile, median, mean, 3rd quartile, and maximum values. 
        # summary(z2): gives a similar statistical summary of the z-scores in z2.
        # col="darkgreen": make curve dark green to distinguish it from the histogram bars
  
    # Are the summaries the same or different?
    # Does it make sense to compare the overall distributions here?
    # Does it make sense to compare individual data points from alternate distributions here?

#### A7. Standardizing tooth lengths for comparison ####
    
    standardized_len <- scale(ToothGrowth$len)
     
      mean(standardized_len)
      mean(ToothGrowth$len)
      
      sd(standardized_len)
    
      # scale(): standardizes the data by subtracting the mean of the len column from each value and then dividing by the standard deviation, converting the values into z-scores
      # standardized_len <-assigned z-scores to a new variable named standardized_len, which contains the transformed tooth length values, with a mean of 0 and a standard deviation of 1.
      # mean(standardized_len): The mean() function calculates the average of all the values in the standardized_len vector.
        # Since standardized_len was created by standardizing the len column, the expected mean of standardized_len should be 0. 
        # This code confirms that the data has been correctly standardized.
      # sd(standardized_len): calculates the standard deviation of the values in the standardized_len vector. 
        # Since standardized_len was created by standardizing the len column, the expected standard deviation should be 1. 
        # This code confirms that the data has been correctly standardized.
  
    # What do you see when you check the mean and standard deviation of standardized_len versus len?
    # Why do we observe this?
    
      
#### A8. R Code Example: Calculate z-scores for specific PSQI values ####
     
     psqi_mean <- 13.45
     psqi_sd <- 3.61
     z_score_psqi_17 <- (17 - psqi_mean) / psqi_sd
     z_score_psqi_8 <- (8 - psqi_mean) / psqi_sd
     z_score_psqi_21 <- (21 - psqi_mean) / psqi_sd
     c(z_score_psqi_17, z_score_psqi_8, z_score_psqi_21)
     
        # “psqi_mean <- 13.45”: assigns the value of 13.45 to the variable psqi_mean
        # “psqi_sd <- 3.61”: assigns the value of 3.61 to the variable psqi_sd
        # “(17 - psqi_mean)”: Subtracts the mean PSQI score (13.45) from 17, resulting in 3.55. This difference represents how much the PSQI score of 17 deviates from the average score. 
        # “/ psqi_sd”: Divides this difference by the standard deviation (3.61). The result is a z-score that represents how many standard deviations the score of 17 is from the mean.
        # “z_score_psqi_17 <-”: Assigns the calculated z-score to the variable z_score_psqi_17
        # 8 - psqi_mean”: Subtracts the mean PSQI score (13.45) from 8, resulting in -5.45. This difference indicates how much the PSQI score of 8 is below the average score.
        # “/ psqi_sd”: Divides this difference by the standard deviation (3.61). The result is a negative z-score, representing how many standard deviations below the mean the score of 8 is.
        # “z_score_psqi_8 <-”: Assigns the calculated z-score to the variable z_score_psqi_8.
        # “21 - psqi_mean”: Subtracts the mean PSQI score (13.45) from 21, resulting in 7.55. This difference represents how much the PSQI score of 21 deviates above the average score.
        # “/ psqi_sd”: Divides this difference by the standard deviation (3.61). The result is a positive z-score, representing how many standard deviations above the mean the score of 21 is.
        # “z_score_psqi_21 <-”: Assigns the calculated z-score to the variable z_score_psqi_21.
        # c(z_score_psqi_17, z_score_psqi_8, z_score_psqi_21): The c() function combines the three individual z-score variables into a vector, making it easier to handle and display them together.
  
    # Now check the Z scores for other possible psqi data points
    # What can we see about these data points using this comparison technique that we couldn't see before taking z scores?
    
     