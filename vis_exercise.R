setwd("/Users/benxue/Desktop/R")
library(tidyverse)
pixar <- read_csv("pixar.csv")

# 1.Scatter of Rotten Tomatoes vs box office + trend line. Do critics predict cash?
ggplot(pixar, aes(x=rotten_tomatoes, y=box_office_mil)) + 
  geom_point() +
  geom_smooth(method="lm",se=FALSE, color="blue")

# 2. Boxplot comparing sequels (number or "Dory") vs originals. Which wins?
pixar |> 
  mutate(is_sequel = grepl("[0-9]",film)) |> 
  ggplot(aes(x=is_sequel, y=box_office_mil)) +
  geom_boxplot()

# 3. Bar chart of the top 10 films by PROFIT, sorted, colored by profit > 0.
pixar |> 
  arrange(desc(profit_mil)) |>
  head(10) |> 
  ggplot(aes(x=reorder(film,profit_mil), y=profit_mil)) +
  geom_col() +
  coord_flip() +
  theme_minimal()

# Line chart of box office over years. Highlight 2020-2022 in a different color.
ggplot(pixar, aes(x=year, y=box_office_mil, color=year >= 2020 & year <= 2022)) +
  geom_line() +
  geom_point()
