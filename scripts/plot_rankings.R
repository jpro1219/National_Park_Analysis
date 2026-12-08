library(tidyverse)

ranked <- read_csv("data/derived/ranked_species.csv")
line_data <- read_csv("data/derived/line_data.csv")

source("scripts/species_to_x.R")

n_ranks <- n_distinct(ranked$unit_type)

plot <- ggplot(ranked) +
  geom_rect(
    aes(
      xmin = species_to_x(species_type) - 0.5,
      xmax = species_to_x(species_type) + 0.5,
      ymin = rank - 0.45,
      ymax = rank + 0.45,
      fill = unit_type
    ),
    show.legend = FALSE
  ) +
  geom_text(
    aes(
      x = species_to_x(species_type),
      y = rank,
      label = unit_type
    ),
    size = 2.8
  ) +
  geom_segment(
    data = line_data,
    aes(
      x = -0.5,
      xend = 0.5,
      y = bird_rank,
      yend = mammal_rank,
      color = unit_type
    ),
    show.legend = FALSE
  ) +
  scale_y_reverse(
    breaks = seq_len(n_ranks),
    limits = c(n_ranks + 0.5, 0.5)
  ) +
  scale_x_continuous(
    breaks = c(-1, 1),
    labels = c("Bird", "Mammal")
  ) +
  labs(
    x = "Species group",
    y = "Rank",
    title = "Park Unit Type Rankings by Recorded Species"
  ) +
  theme_minimal()

ggsave(
  "output/unit_type_species_rankings.png",
  plot = plot,
  width = 10,
  height = 7
)