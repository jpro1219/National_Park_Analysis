library(tidyverse)

parks <- read_csv("data/derived/park_analysis.csv")

ranked <- parks |>
  filter(
    !is.na(unit_type),
    !is.na(bird_species),
    !is.na(mammal_species)
  ) |>
  group_by(unit_type) |>
  summarize(
    Bird = median(bird_species),
    Mammal = median(mammal_species)
  ) |>
  pivot_longer(
    cols = c(Bird, Mammal),
    names_to = "species_type",
    values_to = "median_count"
  ) |>
  group_by(species_type) |>
  arrange(desc(median_count), unit_type, .by_group = TRUE) |>
  mutate(rank = row_number()) |>
  ungroup()

write_csv(ranked, "data/derived/ranked_species.csv")