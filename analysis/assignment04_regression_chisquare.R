#Q1 step2
observedF <- c(146, 57, 208, 89)

# Expected proportions
expectedpro <- c(0.25, 0.15, 0.40, 0.20)

# Total observations
totalobs <- sum(observedF)

# Expected frequencies
expectedF <- totalobs * expectedpro

# Chi-squared test statistic
chisquared_stat <- sum((observedF - expectedF)^2 / expectedF)

chisquared_stat
#9.378

#Q1 step3
# Degrees of freedom
dfr <- length(observedF) - 1

# Significance level
alpha <- 0.01

# Critical value from chi-squared distribution
crivalue <- qchisq(1 - alpha, dfr)

crivalue
#11.34487

#Q1 step4
if (chisquared_stat > crivalue) {
  Conclusion <- "Reject the null hypothesis. The relative market share is not what is stated."
} else {
  Conclusion <- "Fail to reject the null hypothesis. There is insufficient information to conclude that the proportionate market share is not what is stated."
}

Conclusion

#Q2 partA 
#Step1
x <- c(2, 3, 5, 4, 3, 5, 7, 6, 7, 8)
y <- c(20, 28, 40, 45, 37, 52, 54, 43, 65, 56)

# Calculate means
xmean <- mean(x)
ymean <- mean(y)

# Calculate (xi - x_mean)(yi - y_mean)
xydiff <- (x - xmean) * (y - ymean)
xydiff_Sum <- sum(xydiff)
xydiff_Sum
#214

#step2
#(xi - x_mean)^2
xxdiff <- (x - xmean)^2
xxdiff_Sum <- sum(xxdiff)
xxdiff_Sum
#36

#step3
# b1
b1 <- xydiff_Sum / xxdiff_Sum
b1
#5.944444

#step4
# Calculate b0
b0 <- ymean - b1 * xmean
b0
#14.27778

#Partb
#step2
# residuals
ypred <- b0 + b1 * x
Residuals <- y - ypred

# standard error of residuals
ste_res <- sqrt(sum(Residuals^2) / (length(y) - 2))

# standard error of slope
ste_b1 <- ste_res / sqrt(sum((x - xmean)^2))

# Calculating t-statistic
tstat <- b1 / ste_b1
tstat
#5.203287

#step3

Alpha <- 0.02

# Degrees of freedom
DF <- length(x) - 2

# Critical value from t-distribution
t_cri <- qt(1 - Alpha / 2, DF)
t_cri
#2.896459

#Step4
# Conclusion
if (abs(tstat) > t_cri) {
  Conclusion2 <- "Reject the null hypothesis"
} else {
  Conclusion2 <- "Fail to reject the null hypothesis"
}
Conclusion2
#"Reject the null hypothesis"

#Q3
#step1
library(readr)
Assignment_4_data <- read_xlsx("data/Assignment4_profit_data.xlsx")

Y <- as.matrix(Assignment_4_data$`Profit(y)`)
Y

#step2
X <- cbind(1, as.matrix(Assignment_4_data[,c("Hours(x1)", "Cost(x2)")]))
X

#Step3
Beta_hat <- solve(t(X) %*% X) %*% t(X) %*% Y

#beta coefficients
colnames(Beta_hat) <- NULL  
rownames(Beta_hat) <- c("Intercept", "Beta1", "Beta2")
#step4
print(Beta_hat)