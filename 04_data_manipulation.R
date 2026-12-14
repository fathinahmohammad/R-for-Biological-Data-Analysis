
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
