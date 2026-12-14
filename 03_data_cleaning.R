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

