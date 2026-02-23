# Maize Yield Under Drought Stress
# Author: Samson Ejigbo
# Objective: Evaluate effect of drought stress on maize yield

# Load library
library(ggplot2)

# Set seed for reproducibility
set.seed(123)

# Simulate yield data (tons per hectare)
yield_normal  <- rnorm(30, mean = 5, sd = 0.5)
yield_drought <- rnorm(30, mean = 3.8, sd = 0.6)

# Create data frame
data <- data.frame(
  Yield = c(yield_normal, yield_drought),
  Condition = rep(c("Normal", "Drought"), each = 30)
)

# Summary statistics
summary_stats <- aggregate(Yield ~ Condition, data, mean)
print(summary_stats)

# Boxplot
ggplot(data, aes(x = Condition, y = Yield)) +
  geom_boxplot() +
  theme_minimal() +
  labs(title = "Effect of Drought Stress on Maize Yield")

# Statistical test
t_test_result <- t.test(Yield ~ Condition, data = data)
print(t_test_result)
