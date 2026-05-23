# Cola Consumer Survey — Applied Statistics in R

End-to-end statistical analysis across four assignments covering **exploratory data analysis**, **probability distributions**, **confidence intervals**, **hypothesis testing**, and **regression** — applied to real consumer survey data and Canadian immigration permit data.

Built across four assignments for the Applied Statistics course (STAT8021) — Predictive Analytics (Sem 1), Conestoga College.

---

## Objective

Apply core statistical concepts in R — from frequency tables and cross-tabulations through to chi-square tests and multiple regression via matrix algebra — using real datasets including a cola consumer survey and Canadian government immigration permit data.

---

## Datasets

All datasets are included in the `data/` folder — no external downloads needed.

| File | Description |
|---|---|
| `ColaSurvey.xlsx` | Cola consumer preferences — sweetness, brand, prior purchase |
| `EN_ODP_annual_permits.xlsx` | Canadian immigration permits by country (2000–2023) |
| `Assignment4_profit_data.xlsx` | Business profit vs hours and cost (multiple regression) |

---

## Assignments Overview

### Assignment 1 — EDA & Frequency Analysis (`assignment01_eda_frequency.R`)
Applied to the Cola Survey and Canadian immigration permit datasets:
- Pie chart of sweetness preference distribution
- Relative frequency bar chart of prior purchases
- Cross-tabulation of cola preference vs sweetness preference (with grouped bar chart)
- Histogram and boxplot of 2023 immigration permits
- Country-level mean and variance analysis across 2000–2023
- Line plot of annual total permits over time
- Binomial probability — food preference survey at Conestoga Guelph campus

### Assignment 2 — Probability Distributions (`assignment02_probability_distributions.R`)
- Sample space enumeration for 3-coin toss experiment
- Binomial distribution — probability table and bar chart of number of heads (p=0.75)
- Poisson distribution — customer arrival probabilities (λ=40)
- Hypergeometric distribution — gender sampling from a student population of 550
- Normal distribution — age-based probability calculations using `pnorm()`

### Assignment 3 — Confidence Intervals & Hypothesis Testing (`assignment03_confidence_intervals_hypothesis.R`)
Applied to the ISLR2 `Wage` dataset:
- Histogram of overall wage distribution
- 98% confidence interval for mean wage using z-distribution
- Boxplot of wages by education level
- 95% confidence intervals for mean wage by race (loop over factor levels using t-distribution)
- One-sample t-test: manual t-statistic calculation and p-value
- Sample size determination (iterative t-based method)

### Assignment 4 — Regression & Chi-Square (`assignment04_regression_chisquare.R`)
- Chi-square goodness-of-fit test for market share proportions (manual calculation)
- Simple linear regression from scratch: slope (b1), intercept (b0), residuals, standard error, t-statistic
- Multiple regression via matrix algebra: β̂ = (XᵀX)⁻¹Xᵀy applied to profit vs hours and cost data

---

## Key Skills Demonstrated

| Area | Techniques |
|---|---|
| EDA | Frequency tables, cross-tabulations, pie charts, bar charts, histograms, boxplots |
| Probability | Binomial, Poisson, Hypergeometric, Normal distributions |
| Inference | Confidence intervals, t-tests, z-tests, sample size calculation |
| Regression | Simple linear regression (manual), multiple regression (matrix algebra), chi-square test |
| R tools | `ggplot2`, `readxl`, `dplyr`, `ISLR2`, base R stats |

---

## Repo Structure

```
cola-survey-eda/
│
├── README.md
├── .gitignore
│
├── analysis/
│   ├── assignment01_eda_frequency.R               # EDA, frequency charts, immigration permits
│   ├── assignment02_probability_distributions.R   # Binomial, Poisson, Hypergeometric, Normal
│   ├── assignment03_confidence_intervals_hypothesis.R  # CI, t-tests, sample size
│   └── assignment04_regression_chisquare.R        # Chi-square, simple & multiple regression
│
├── data/
│   ├── ColaSurvey.xlsx               # Cola consumer survey
│   ├── EN_ODP_annual_permits.xlsx    # Canadian immigration permits (2000–2023)
│   └── Assignment4_profit_data.xlsx  # Profit, hours, cost dataset
│
├── report/
│   ├── Assignment1_Questions.docx    # Assignment 1 question sheet
│   ├── Assignment2_Report.docx       # Assignment 2 written report
│   └── Assignment4_Questions.docx    # Assignment 4 question sheet
│
└── outputs/                          # Saved plots from each assignment
```

---

## How to Run

**Prerequisites:** R (≥ 4.0) with the following packages:

```r
install.packages(c("readxl", "ggplot2", "dplyr", "ISLR2"))
```

**Run any assignment** (from the repo root):

```r
source("analysis/assignment01_eda_frequency.R")
source("analysis/assignment02_probability_distributions.R")
source("analysis/assignment03_confidence_intervals_hypothesis.R")
source("analysis/assignment04_regression_chisquare.R")
```

All file paths point to the `data/` folder — no path changes needed.

> Tip: Open the repo as an RStudio Project (File → New Project → Existing Directory) so the working directory is set automatically.

---

## Academic Context

**Course:** Applied Statistics (STAT8021)  
**Program:** Post-Graduate Diploma in Predictive Analytics  
**Institution:** Conestoga College, Ontario, Canada  
**Semester:** Fall 2024
