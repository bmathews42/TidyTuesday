library(tidyverse)

euroleague_basketball <- readr::read_csv('https://raw.githubusercontent.com/rfordatascience/tidytuesday/main/data/2025/2025-10-07/euroleague_basketball.csv')%>%
  filter(Titles_Won > 0) %>%
  select(Country, Team, Titles_Won)

ggplot(euroleague_basketball, aes(
  x = reorder(Country, Titles_Won, sum),
  y = Titles_Won,
  fill = Team
)) +
  geom_col() +
  coord_flip() +
  theme_minimal() +
  labs(
    title = "Titles Won per Country and Team",
    x = "Country",
    y = "Titles Won"
  ) +
  theme(legend.position = "right",
        ) +
  scale_y_continuous(breaks = seq(0, 10, by = 1)) +
  scale_fill_brewer(palette = "Set2")
