state_region <- c(
  CT = "Northeast", ME = "Northeast", MA = "Northeast",
  NH = "Northeast", RI = "Northeast", VT = "Northeast",
  NJ = "Northeast", NY = "Northeast", PA = "Northeast",
  IL = "Midwest", IN = "Midwest", MI = "Midwest",
  OH = "Midwest", WI = "Midwest", IA = "Midwest",
  KS = "Midwest", MN = "Midwest", MO = "Midwest",
  NE = "Midwest", ND = "Midwest", SD = "Midwest",
  DE = "South", FL = "South", GA = "South",
  MD = "South", NC = "South", SC = "South",
  VA = "South", WV = "South", AL = "South",
  KY = "South", MS = "South", TN = "South",
  AR = "South", LA = "South", OK = "South",
  TX = "South", DC = "South",
  AZ = "West", CO = "West", ID = "West",
  MT = "West", NV = "West", NM = "West",
  UT = "West", WY = "West", CA = "West", 
  OR = "West", WA = "West",
  AS = "Territories", GU = "Territories", MP = "Territories",
  PR = "Territories", VI = "Territories",
  AK = "Alaska",
  HI = "Hawaii"
)

states_region <- function(states) {
  if (is.na(states) || states == "") return("Unknown")
  state_codes <- strsplit(states, "\\|")[[1]]
  regions <- unique(unname(state_region[state_codes]))
  if (length(regions) == 0) {
    "Unknown"
  } else if (length(regions) == 1) {
    regions
  } else {
    "Multi-region"
  }
}