setwd("/Users/benxue/Desktop/R")

library(tidyverse)
pixar <- read_csv("pixar.csv")

# 1. scatter plot: box office against budget
ggplot(pixar, aes(x=budget_mil, y=box_office_mil)) + 
  geom_point() +
  labs(
    x = "Budget (USD million)",
    y = "Box Office (USD million)"
  ) +
  theme_minimal() +
  geom_smooth(method="lm", se=FALSE)

# 2. trend plot: box office over years
ggplot(pixar, aes(x=year, y=box_office_mil)) +
  geom_line() +
  labs(
    x = "Year",
    y = "Box Office (USD million)"
  ) +
  theme_minimal() 

# 3. histogram for run time
ggplot(pixar, aes(x=run_time)) +
  geom_histogram(binwidth = 5, fill="steelblue")

# 4. boxplot for box office, by ratings
ggplot(pixar, aes(x=rating, y=box_office_mil)) +
  geom_boxplot() +
  geom_jitter()

# 5. barchart for box office of top 10 movies
pixar |> 
  arrange(desc(box_office_mil)) |> 
  head(10) |> 
  ggplot(aes(x=reorder(x=film,box_office_mil), y=box_office_mil)) +
  geom_col() +
  coord_flip()
