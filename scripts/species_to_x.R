species_to_x <- function(s) {
  x = c("Bird" = -1, "Mammal" = 1)
  x[s]
}