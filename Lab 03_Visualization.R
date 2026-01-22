
# R Lab 3
# Roheeni Saxena
# PUBH 6625
# September 10, 2025

##################################################
#### Table of Contents ####
# 0: Preparation 
# A: Data Visualizations
# A1: Histograms
# A2: Bar Plots
# A3: Dot Plots
# A4: Scatter Plots
# A5: Box Plots
# A6: Time Plots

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


####********************
#### A: Data Visualizations ####
####********************

#### A1. Histograms ####

hist(ToothGrowth$len, main="Histogram of Tooth Length", xlab="Length", col="88690")

    # hist(): This function generates a histogram.
    # ToothGrowth$len: The data plotted, in this case, the len variable from ToothGrowth dataset.
    # main="Histogram of Tooth Length": Sets the title of the graph.
    # xlab="Length": Labels the X-axis as "Length."
    # col="blue": Changes the color of the bars to blue.

  # Now make your own histogram of any OTHER column in the Tooth Growth Dataset
  # Change the appropriate labels 
  # Add any missing labels
  # Make the plot any color other than blue 

#### A2. Bar Plots ####
barplot(table(ToothGrowth$supp), main="Barplot of Supplement Type", col="lightgreen")

barplot(table(ToothGrowth$len), main="Barplot of Length", col="lightgreen")

    # barplot(): This function generates a bar chart.
    # table(ToothGrowth$supp): The table() function counts the occurrences of each category in the supp variable, providing data for the bar chart.
    # main="Barplot of Supplement Type": Sets the title of the chart.
    # col="lightgreen": Changes the color of the bars to light green.

  # Now make your own barplot of any OTHER column in the Tooth Growth Dataset
  # Change the appropriate labels 
  # Add any missing labels
  # Make the plot any color other than light green 

#### A3. Dot Plots	####

stripchart(ToothGrowth$len, method="stack", col="red", pch=19)

stripchart(ToothGrowth$dose, method="stack", col="red", pch=19)

    # stripchart(): This function generates a dot plot.
    # ToothGrowth$len: The data being plotted, specifically the len variable.
    # method="stack": Stacks dots vertically if multiple data points have the same value.
    # col="red": Changes the color of the dots to red.
    # pch=19: Specifies the shape of the dots (19 corresponds to filled circles).

  # Now make your own dotplot of any OTHER column in the Tooth Growth Dataset
  # Change the appropriate labels 
  # Make the plot any color other than red
  # Add any missing labels
  # Make the shape of the dots anything other than filled circles

#### A4. Scatter Plots ####

plot(ToothGrowth$len, ToothGrowth$dose, main="Scatterplot of Length vs Dose", xlab="Dose", ylab="Length", col="blue")

    # plot(): This function generates a scatterplot.
    # ToothGrowth$len + ToothGrowth$dose: variables plotted against each other on X&Y axes
    # main="Scatterplot of Length vs Dose": Sets the title of the scatterplot.
    # xlab="Dose" and ylab="Length": Label the X and Y axes.
    # col="blue": Changes the color of the points to blue.

  # Now make your own plot of any OTHER column in the Tooth Growth Dataset
  # Change the appropriate labels 
  # Add any missing labels
  # Make the plot any color other than blue

#### A5. Box Plots	####
  
boxplot(len ~ supp, data=ToothGrowth, main="Boxplot of Tooth Length by Supplement", xlab="Supplement", ylab="Length", col="orange")

    # boxplot(): This function generates a boxplot.
    # len ~ supp: This formula syntax indicates that len is being plotted by the categories in supp.
    # data=ToothGrowth: Specifies that the data is coming from the ToothGrowth dataset.
    # main="Boxplot of Tooth Length by Supplement": Sets the title of the boxplot.
    # xlab="Supplement" and ylab="Length": Label the X and Y axes.
    # col="orange": Changes the color of the boxplot to orange.
    
  # Now make your own plot of any OTHER column in the Tooth Growth Dataset
  # Change the appropriate labels 
  # Add any missing labels
  # Make the plot any color other than blue  
    

#### A6. Time Plot	####
ToothGrowth

plot(ToothGrowth$len, type="o", main="Time Plot of Tooth Length", xlab="Observation", ylab="Length")
    
    # plot(): This function generates a time plot.
    # ToothGrowth$len: Data being plotted on the Y-axis.
    # type="o": Connects the data points with both lines and circles.
    # main="Time Plot of Tooth Length": Sets the title of the plot.
    # xlab="Observation" and ylab="Length": Label the X and Y axes.
    
    
  # Now make your own plot of any OTHER column in the Tooth Growth Dataset
  # Change the appropriate labels 
  # Add any missing labels
  # Make the plot any color other than blue  

    
    
#### A7. Pie Chart	####

pie(table(ToothGrowth$supp), main="Pie Chart of Supplement Type")

    # pie(): This function generates a pie chart.
    # table(ToothGrowth$supp): The table() function counts the occurrences of each category in supp.
    # main="Pie Chart of Supplement Type": Sets the title of the pie chart.

  # Now make your own plot of any OTHER column in the Tooth Growth Dataset
  # Change the appropriate labels 
  # Make the plot any color other than blue  
