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

