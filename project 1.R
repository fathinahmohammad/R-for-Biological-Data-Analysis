

# 1 - Variables, operators and data types
# Assign values to variables

sample_size <- 60
dose <- 0.5
supplement <- "OJ"
is_treated <- TRUE


# practice

class(sample_size)
class(dose)
class(supplement)
class(is_treated)

# Arithmetic operators
60 + 10
60 - 10
60 * 2
60 / 6
2^3
sqrt(60)

# Comparison operators
dose > 1
dose == 0.5
dose != 2


# 2 - Vectors and data structures

doses <- c(0.5, 1, 2)

doses
length(doses)
sum(doses)
mean(doses)

# Access individual values
doses[1]
doses[2]
doses[3]

# Filter values
doses[doses > 0.5]


#other data structure 

# Factor
groups <- factor(c("OJ", "VC", "OJ"))

# Matrix
matrix(doses, nrow = 1)

# List
experiment <- list(
  sample_size = 60,
  dosage = doses,
  supplement = groups
)

# Data frame
example <- data.frame(
  dose = doses,
  sample_size = c(20, 20, 20)
)

example


# 3 - Import real experimental data

# Load real experimental dataset
data("ToothGrowth")

df <- ToothGrowth

# Display dataset
df

# Open data viewer
View(df)




## practice import and export CSV


dir.create("data", showWarnings = FALSE)

write.csv(
  df,
  "data/ToothGrowth.csv",
  row.names = FALSE
)

df <- read.csv("data/ToothGrowth.csv")



# 4 - data exploration


head(df)
tail(df)

dim(df)
nrow(df)
ncol(df)

names(df)
str(df)
summary(df)

unique(df$supp)
unique(df$dose)

table(df$supp)
table(df$dose)
table(df$supp, df$dose)



# 5 - data cleaning



# Check missing values
is.na(df)
sum(is.na(df))
colSums(is.na(df))

# Check identical rows
sum(duplicated(df))

# Check data types
str(df)

# Convert to categorical variables
df$supp <- as.factor(df$supp)
df$dose <- as.factor(df$dose)

# Rename columns
names(df) <- c(
  "length",
  "supplement",
  "dose"
)

str(df)



## to practice missing value without change the original data



practice_df <- df

practice_df$length[1] <- NA

sum(is.na(practice_df))

# Remove missing observations
clean_practice <- na.omit(practice_df)



# 6 - data manipulation with dplyr


install.packages("tidyverse")
library(tidyverse)




# create script 04_data_manipulation.R


# Select specific columns
df %>%
  select(length, dose)

# Filter a treatment group
df %>%
  filter(supplement == "OJ")

# Filter multiple conditions
df %>%
  filter(supplement == "OJ", dose == "2")

# Sort observations
df %>%
  arrange(desc(length))

# Create a new column
df %>%
  mutate(length_squared = length^2)

# Count observations
df %>%
  count(supplement, dose)



### Simbol %>% dipanggil pipe. 
### Meaning we take output from previous step and send to next 


# 7 - descriptive statistic


mean(df$length)
median(df$length)
sd(df$length)
var(df$length)
min(df$length)
max(df$length)
range(df$length)
quantile(df$length)



## calculate statistic for each treatment group


results <- df %>%
  group_by(supplement, dose) %>%
  summarise(
    n = n(),
    mean = mean(length),
    median = median(length),
    sd = sd(length),
    se = sd(length) / sqrt(n()),
    .groups = "drop"
  )

results



# have problem 
# want to fix:

names(df)

str(df)
dim(df)


## fix dataframe


df <- ToothGrowth

names(df) <- c("length", "supplement", "dose")

df$supplement <- as.factor(df$supplement)
df$dose <- as.factor(df$dose)

# then verify


names(df)
dim(df)


## run again the statistical analysis

library(dplyr)

results <- df %>%
  group_by(supplement, dose) %>%
  summarise(
    n = n(),
    mean = mean(length),
    median = median(length),
    sd = sd(length),
    se = sd(length) / sqrt(n()),
    .groups = "drop"
  )

results




# continue statistical descriptive


mean(df$length)
median(df$length)
sd(df$length)
var(df$length)
min(df$length)
max(df$length)
range(df$length)
quantile(df$length)


# 8 - Data visualization with ggplot2

## Create script 05_visualization.R

# histogram - to see distribution on some variable 

ggplot(df, aes(x = length)) +
  geom_histogram(
    bins = 10,
    fill = "steelblue",
    color = "white"
  ) +
  theme_minimal()


# boxplot - Untuk membandingkan distribution, median dan variability antara treatment groups.

p <- ggplot(
  df,
  aes(x = dose, y = length, fill = supplement)
) +
  geom_boxplot() +
  labs(
    title = "Effect of Vitamin C on Tooth Growth",
    x = "Vitamin C dose (mg/day)",
    y = "Odontoblast length",
    fill = "Supplement"
  ) +
  theme_minimal()

p

p <- ggplot(
  df,
  aes(x = dose, y = length, fill = supplement)
) +
  geom_boxplot() +
  labs(
    title = "Effect of Vitamin C on Tooth Growth",
    x = "Vitamin C dose (mg/day)",
    y = "Odontoblast length",
    fill = "Supplement"
  ) +
  theme_minimal()

p


# bar chart with error bars - to compare mean and standard error

ggplot(
  results,
  aes(x = dose, y = mean, fill = supplement)
) +
  geom_col(position = position_dodge(0.9)) +
  geom_errorbar(
    aes(ymin = mean - se, ymax = mean + se),
    position = position_dodge(0.9),
    width = 0.2
  ) +
  theme_minimal()


# scatterplot

ggplot(ToothGrowth, aes(
  x = dose, y = len, color = supp
)) +
  geom_jitter(width = 0.03, height = 0) +
  theme_minimal()



### save graph on github

dir.create("figures", showWarnings = FALSE)

ggsave(
  "figures/tooth_growth_boxplot.png",
  plot = p,
  width = 8,
  height = 5,
  dpi = 300
)




