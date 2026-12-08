library(tidyverse)

ranked <- read_csv("data/derived/ranked_species.csv")

bird <- ranked |>
  filter(species_type == "Bird") |>
  select(unit_type, bird_rank = rank)

mammal <- ranked |>
  filter(species_type == "Mammal") |>
  select(unit_type, mammal_rank = rank)

line_data <- bird |>
  left_join(mammal, by = "unit_type")

write_csv(line_data, "data/derived/line_data.csv")