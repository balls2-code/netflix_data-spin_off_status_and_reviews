#balls2-final_project.R
# STA 145 Final Project, Activity 3.1: Upload your Data into R

# Step 3: load the tidyverse
library(readr)

# Step 4: set the working directory and load the data
setwd("/courses/STA145/balls2")
data <- read_delim("data.csv")

# Step 5: run the three checks
dim(data)
names(data)
summary(data)

# descriptive statistics for table 1
# for a quantitative variable

# generate summary statistics for reviews
mean(data$reviews)
sd(data$reviews)
min(data$reviews)
max(data$reviews)
hist(data$reviews)
summary(data$reviews)

# for a qualitative variable
#generate proportions
table(data$spin_off_status)

# linear regression test
linear_relationship <- lm(reviews ~ as.factor(spin_off_status), data = data)
summary(linear_relationship)

# box plot
boxplot(data$reviews ~ data$spin_off_status)

# histogram of residuals
hist(residuals(linear_relationship))
