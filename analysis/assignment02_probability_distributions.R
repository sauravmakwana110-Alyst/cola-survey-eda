library(ggplot2)
#Q1A
# Defining the outcomes for each coin toss
outcomes <- c("H", "T")

# Generating possible combinations of three coin tosses
Sample_Space <- expand.grid(outcomes, outcomes, outcomes)
colnames(Sample_Space) <- c("Coin1", "Coin2", "Coin3")

print("Sample Space:")
print(Sample_Space)
#There are 8 possible outcomes.

#Q1B
# Possible values of the random variable X (number of heads)
possible_X_values <- 0:3
print("Possible Values of X:")
print(possible_X_values)
# it is 0, 1, 2, 3

#Q1C
# Calculating probabilities
prb_heads_0 <- dbinom(0, size = 3, prob = 0.75)
prb_heads_1 <- dbinom(1, size = 3, prob = 0.75)
prb_heads_2 <- dbinom(2, size = 3, prob = 0.75)
prb_heads_3 <- dbinom(3, size = 3, prob = 0.75)

# data frame for the probability distribution table
probability_table <- data.frame(
  Number_of_Heads = c(0, 1, 2, 3),
  Probability = c(prb_heads_0, prb_heads_1, prb_heads_2, prb_heads_3)
)
print(probability_table)
# Number_of_Heads Probability
#1               0    0.015625
#2               1    0.140625
#3               2    0.421875
#4               3    0.421875

#Q1D
ggplot(probability_table, aes(x = factor(Number_of_Heads), y = Probability)) +
  geom_bar(stat = "identity") +
  labs(
    title = "Probability Distribution of Number of Heads",
    x = "Number of Heads",
    y = "Probability"
  ) +
  ylim(0, 1) +
  theme_minimal() 

#Q2a
# Rate parameter lambda
lambda <- 40

# Number of customers
k <- 15
# Probability of 15 customers
prb_15 <- dpois(k, lambda)
prb_15

#Q2b
# Probability of more than 35 customers
prb_35more <- 1 - ppois(35, lambda)
prb_35more

#Q3a
# Total students
S <- 550

# male students
M <- 280

# female students
F <- S - M

# Number of students to draw
n <- 5

# Number of females to draw
k <- 4

# Probability of drawing exactly 4 females
prb_female4 <- dhyper(k, F, S - F, n)
prb_female4

#Q3b  
# Probability of drawing at least 3 males
prb_least_3_males <- 1 - phyper(2,K, S - K, n)
prb_least_3_males

#Q4a
# Parameters
mean <- 40.6
sd <- 16.2
Age <- 14

# Probability calculation
prb_younger_than_14 <- pnorm(Age, mean, sd)
prb_younger_than_14

#Q4b
# Probability calculation
prb_btwn_35_and_45 <- pnorm(45, mean, sd) - pnorm(35, mean, sd)
prb_btwn_35_and_45
