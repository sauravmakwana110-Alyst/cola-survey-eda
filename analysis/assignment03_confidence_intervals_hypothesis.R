library(ISLR2)
data3 <- ISLR2::Wage
#Q1A
# Plot the histogram of overall wage
hist(data3$wage, main = "Overall Wage Histogram", xlab = "Wage", col = "lightblue", border = "black")

#Q1B
#mean and standard deviation of wages
meanwage <- mean(data3$wage)
sdwage <- sd(data3$wage)
n <- length(data3$wage)

#critical value for 98% confidence level
Alpha <- 0.02
z <- qnorm(1 - Alpha / 2)

# Margin of Error
ME <- z * (sdwage / sqrt(n))
ME
#1.772343

#Q1c
# Interval Estimate
Lowerbound <- meanwage - ME
Upperbound <- meanwage + ME
c(Lowerbound, Upperbound)
#109.9313 113.4760

#Q1d
# Boxplot of wage by education
boxplot(wage ~ education, data = data3, main = "Boxplot of Wage by Education", xlab = "Education Level", ylab = "Wage", col = "lightgreen")

#Q1E
#interval estimate for each race category
Racelevels <- levels(data3$race)
int_estimates <- data.frame(Race = character(), Lower_Bound = numeric(), Upper_Bound = numeric(), stringsAsFactors = FALSE)

for (race in Racelevels) {
  Wagesrace <- data3$wage[data3$race == race]
  Meanrace <- mean(Wagesrace)
  sdrace <- sd(Wagesrace)
  nrace <- length(Wagesrace)
  tvalue <- qt(0.975, df = nrace - 1)
  MErace <- tvalue * (sdrace / sqrt(nrace))
  
  Lowerbound_race <- Meanrace - MErace
  Upperbound_race <- Meanrace + MErace
  
  int_estimates <- rbind(int_estimates, data.frame(Race = race, Lower_Bound = Lowerbound_race, Upper_Bound = Upperbound_race))
}

int_estimates

#Q2b
Xbar <- 42
mu <- 40
s <- 8
n <- 64

tstat <- (Xbar - mu) / (s / sqrt(n))
tstat

# Answer is 2

#Q2c
alpha <- 0.05
df <- n - 1

cri_value <- qt(1 - alpha / 2, df)
cri_value

# 1.998341

#Q2e
Pvalue <- 2 * pt(-abs(tstat), df)
Pvalue
#0.04981576

#Q3a
Zvalue <- qnorm(0.975)
Sigma <- 8
E <- 2

n <- (Zvalue * Sigma / E)^2
n <- ceiling(n)
n
#62

#Q3c
# Given values
E <- 2
Sigma <- 8
confi_level <- 0.95

# Initial sample size approximation using z-value
Zvalue <- qnorm(1 - (1 - confi_level) / 2)
Initial_sample_size <- (Zvalue * Sigma / E)^2
Initial_sample_size <- ceiling(Initial_sample_size)  

# Iteratively calculate sample size using t-values
Samplesize <- Initial_sample_size
Previous_sample_size <- 0

while (abs(Samplesize - Previous_sample_size) > 0.01) {
  Previous_sample_size <- Samplesize
  Tvalue <- qt(1 - (1 - confi_level) / 2, df = Samplesize - 1)
  Samplesize <- (Tvalue * Sigma / E)^2
  Samplesize <- ceiling(Samplesize)  
}

Samplesize
#64
