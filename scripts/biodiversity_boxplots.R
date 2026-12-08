library(tidyverse)

parks <- read_csv("data/derived/park_analysis.csv")

biodiversity <- parks |>
  filter(
    !is.na(unit_type),
    !is.na(bird_species),
    !is.na(mammal_species)
  )

unit_order <- biodiversity |>
  group_by(unit_type) |>
  summarize(median_birds = median(bird_species, na.rm = TRUE)) |>
  ungroup() |>
  arrange(median_birds) |>
  pull(unit_type)

plotting_data <- biodiversity |>
  mutate(unit_type = factor(unit_type, levels = unit_order)) |>
  pivot_longer(
    cols = c(bird_species, mammal_species),
    names_to = "species_type",
    values_to = "count"
  )

plotting_data <- plotting_data |>
  mutate(species_type = recode(
    species_type,
    bird_species = "Bird",
    mammal_species = "Mammal"
  ))

plot <- ggplot(plotting_data, aes(x = count, y = unit_type, fill = species_type)) +
  geom_boxplot() +
  labs(
    title = "Bird and Mammal Species Count by Park Designation",
    x = "Park Designation",
    y = "Recorded Species Count",
    fill = "Animal Group"
    ) +
  theme_minimal()

ggsave(
  "output/biodiversity_by_designation.png",
  width = 10,
  height = 7,
)