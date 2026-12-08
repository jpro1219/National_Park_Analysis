library(tidyverse)

parks <- read_csv("data/derived/park_analysis.csv") |>
  filter(
    str_detect(
      designation,
      regex("\\bnational park\\b", ignore_case = TRUE)
    )
  )

park_labels <- read_csv("data/parks.csv") |>
  select(park_code, name, unit_type, designation, states)


pca_input <- parks |>
  select(where(is.numeric), -cumulative_species) |>
  mutate(across(
    everything(),
    ~ replace(.x, is.na(.x), median(.x, na.rm = TRUE))
  )) |>
  select(where(~ sd(.x) > 0))

pca <- prcomp(pca_input, center = TRUE, scale. = TRUE)

scores <- as_tibble(pca$x[, 1:2]) |>
  mutate(park_code = parks$park_code) |>
  left_join(park_labels, by = "park_code")

variance <- tibble(
  component = c("PC1", "PC2"),
  percent = summary(pca)$importance[2, 1:2] * 100
)

dir.create("data/derived", recursive = TRUE, showWarnings = FALSE)

write_csv(scores, "data/derived/pca_scores.csv")
write_csv(variance, "data/derived/pca_variance.csv")