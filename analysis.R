#### ASSIGNMENT 9 ####

# 1.load libraries
library(ggplot2)

# 2.read csv and save as data frame.
df = read.csv("titanic.csv")

# 3.print number of passengers
print(nrow(df))

# 4.print mean age
print(mean(df$Age, na.rm = TRUE))

# 5.create and save age histogram
p = ggplot(df, aes(x = Age)) +
  geom_histogram() +
  labs(title = "Age of passengers", x = "Age", y = "Count")
ggsave("age_hist.png", plot = p, width = 6, height = 4)
