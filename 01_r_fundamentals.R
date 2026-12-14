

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











