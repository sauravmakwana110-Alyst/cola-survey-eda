library(readxl)
library(ggplot2)
library(dplyr)

Data <- read_xlsx("data/ColaSurvey.xlsx")
#Q1.A
Sweetness_fq <- table(Data$`Sweetness Preference`)

pie(Sweetness_fq, 
    main="Frequency Distribution of Sweetness Preference",
    col=rainbow(length(Sweetness_fq)),
    labels=paste(names(Sweetness_fq), ":", Sweetness_fq))

#Q1.B    
prev_purchased_fq <- table(Data$`Previously Purchased`)
Relative_fq <- prev_purchased_fq / sum(prev_purchased_fq)

barplot(Relative_fq, 
        main="Relative Frequency Distribution of Previously Purchased",
        ylab="Relative Frequency",
        names.arg=c("No", "Yes"))

#Q1.C
crosstabulation <- table(Data$`Cola Preference`, Data$`Sweetness Preference`)
print(crosstabulation)

#Q1.D
crosstabulation_dataframe <- as.data.frame(crosstabulation)
colnames(crosstabulation_dataframe) <- c("Cola Preference", "Sweetness Preference", "Frequency")
ggplot(crosstabulation_dataframe, aes(x=`Sweetness Preference`, y=Frequency, fill=`Cola Preference`)) +
  geom_bar(stat="identity", position="dodge") +
  labs(title="Cola Preference vs Sweetness Preference",
       x="Sweetness Preference",
       y="Frequency") +
  scale_fill_manual(values=c("black", "red")) +
  theme_minimal()

#Q2
Data2 <- read_xlsx("data/EN_ODP_annual_permits.xlsx")

#A.
summary(Data2)

#B
Year <- Data2$'2023'
hist(Year, main = "Histogram of Permits of Year 2023", xlab = "Number of Permits",axes=FALSE)
axis(side = 1, at = pretty(Year), labels = format(pretty(Year ), scientific = FALSE))

axis(side = 2)
box()

boxplot(Year, main = "Boxplot of Permits of Year 2023", ylab = "Number of Permits",axes=FALSE)
axis(side = 1)
axis(side = 2,at=pretty(Year),labels=format(pretty(Year),scientific=FALSE))
box()

#C.
Meanpercountry <- apply(Data2[, -1], 1, mean, na.rm = TRUE)
Largestmeancountry <- Data2$'Country of Citizenship'[which.max(Meanpercountry)]

Variancepercountry <- apply(Data2[, -1], 1, var, na.rm = TRUE)

Largestvariancecountry <- Data2$'Country of Citizenship'[which.max(Variancepercountry)]

cat("Country with Largest Mean:", Largestmeancountry, "\n")
cat("Country with Largest Variance:", Largestvariancecountry, "\n")

#D.
TPermits <- colSums(Data2[, -1])  
print(TPermits)
plot(2000:2023, TPermits, type = "l", main = "Annual Total Number of Permits (2000-2023)", xlab = "Years", ylab = "Total no. of Permits",axes=FALSE)
axis(side=1)
axis(side=2,at=pretty(TPermits),labels=format(pretty(TPermits),scientific=FALSE))
box()

#Q3
#A.
#The whole student body on the Conestoga College campus in Guelph would comprise the population of this survey.

#B.
# Number of students in each food style
westernfood <- 52
south_asianfood <- 31
east_asianfood <- 12
others <- 115 - westernfood - south_asianfood - east_asianfood

Foodpreferences <- c("Western Fast Food", "South Asian", "East Asian", "Others")
Preferencescount <- c(westernfood, south_asianfood, east_asianfood, others)
Probability <- Preferencescount / sum(Preferencescount)

#bar chart
barplot(Probability, names.arg = Foodpreferences, xlab = "Food Style", ylab = "Probability", main = "Empirical Distribution of Food Preferences at Guelph Campus")

#C.
N <- 3  # Number of Trials
K <- 3  # Number of Successes
Probability_western <- westernfood / sum(Preferencescount)
Probability_3_western <- dbinom(K, size = N, prob = Probability_western)
Probability_3_western

#D.
Probability_no_south_asian <- (1 - (south_asianfood / sum(Preferencescount))) ^ 4
Probability_at_least_one_south_asian <- 1 - Probability_no_south_asian
Probability_at_least_one_south_asian