library(tidyverse)

parks <- read_csv("data/parks.csv")
entrance_fees <- read_csv("data/entrance_fees.csv")
campgrounds <- read_csv("data/campgrounds.csv")
wildlife <- read_csv("data/wildlife_checklist_counts.csv")

wildlife_summary <- wildlife |>
  group_by(park_code) |>
  summarize(
    bird_species = median(bird_species, na.rm = TRUE),
    mammal_species = median(mammal_species, na.rm = TRUE)
  )

campgrounds_summary <- campgrounds |>
  group_by(park_code) |>
  summarize(
    campground_count = n(),
    campground_sites = sum(total_sites, na.rm = TRUE)
  )

fees_summary <- entrance_fees |>
  group_by(park_code) |>
  summarize(
    fee_count = n(),
    mean_fee = mean(cost_usd, na.rm = TRUE)
  )

park_analysis <- parks |>
  rename(park_bird_species = bird_species) |>
  select(
    park_code, name, designation, unit_type, states, nps_status,
    visitors_2025, alerts_active, park_bird_species,
    dark_sky_certified, timed_entry_required,
    has_entrance_fees, fee_free
  ) |>
  left_join(wildlife_summary, by = "park_code") |>
  left_join(campgrounds_summary, by = "park_code") |>
  left_join(fees_summary, by = "park_code") |>
  mutate(
    cumulative_species = bird_species + mammal_species,
    campground_count = replace_na(campground_count, 0),
    campground_sites = replace_na(campground_sites, 0),
    fee_count = replace_na(fee_count, 0)
  )


write_csv(park_analysis, "data/derived/park_analysis.csv")