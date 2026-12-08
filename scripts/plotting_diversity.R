library(tidyverse)
parks <- read_csv("data/derived/park_analysis.csv")

unit_order <- parks |>
  filter(!is.na(unit_type), !is.na(bird_species)) |>
  group_by(unit_type) |>
  summarize(median_birds = median(bird_species, na.rm = TRUE)) |>
  arrange(median_birds) |>
  mutate(unit_order = row_number()) |>
  select(unit_type, unit_order)

species_plot_data <- parks |>
  filter(
    !is.na(unit_type),
    !is.na(bird_species),
    !is.na(mammal_species)
  ) |>
  pivot_longer(
    cols = c(bird_species, mammal_species),
    names_to = "species_type",
    values_to = "count"
  ) |>
  mutate(
    species_type = recode(
      species_type,
      bird_species = "Bird",
      mammal_species = "Mammal"
    )
  ) |>
  left_join(unit_order, by = "unit_type") |>
  arrange(unit_order, species_type)

write_csv(species_plot_data, "data/derived/species_plot_data.csv")