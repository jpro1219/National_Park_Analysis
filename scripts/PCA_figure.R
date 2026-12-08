library(tidyverse)
library(plotly)
library(htmlwidgets)

source("scripts/states_region.R")

scores <- read_csv(
  "data/derived/pca_scores.csv"
) |>
  mutate(
    region = vapply(states, states_region, character(1)),
    region = factor(region)
  )

variance <- read_csv(
  "data/derived/pca_variance.csv"
)

plot <- plot_ly(
  data = scores,
  x = ~PC1,
  y = ~PC2,
  color = ~region,
  text = ~paste0(
    "<b>", name, "</b>",
    "<br>Park code: ", park_code,
    "<br>Designation: ", designation,
    "<br>Unit type: ", unit_type,
    "<br>State(s): ", states,
    "<br>Region: ", region
  ),
  hoverinfo = "text",
  type = "scatter",
  mode = "markers",
  marker = list(size = 9, opacity = 0.8)
) |>
  layout(
    title = "PCA for National Parks by Region",
    xaxis = list(
      title = paste0(
        "PC1 (", round(variance$percent[variance$component == "PC1"], 1),
        "% of variation)"
      )
    ),
    yaxis = list(
      title = paste0(
        "PC2 (", round(variance$percent[variance$component == "PC2"], 1),
        "% of variation)"
      )
    ),
    legend = list(title = list(text = "Region"))
  )

saveWidget(
  plot,
  "output/park_pca.html",
  selfcontained = FALSE
)