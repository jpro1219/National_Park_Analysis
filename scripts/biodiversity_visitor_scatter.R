library(tidyverse)

plotting_data <- read_csv("data/derived/species_plot_data.csv")

attendance_data <- plotting_data |>
  filter(visitors_2025 > 0, count > 0)

plot <- ggplot(attendance_data, aes(x = count, y = visitors_2025, color = unit_type)) +
  geom_point() +
  geom_smooth(
    aes(group = 1),
    method = "lm",
    formula = y ~ x,
    color = "red"
  ) +
  scale_y_log10() +
  facet_wrap(~species_type, nrow=1, scales = "free_x") +
  labs(
    title = "Park Attendance and Biodiversity",
    x = "Distinct Species Recorded",
    y = "Visitors in 2025 (log scale)",
    color = "Park Designation"
  ) +
  theme_minimal()

ggsave(
  "output/attendance_by_species.png",
  plot,
  width = 10,
  height = 7
)