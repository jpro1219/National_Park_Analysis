report <- c(
  "# 611 Final Project",
  "",
  "## National Parks",
  "",
  "In this project, I analyze biodiversity, attendance, and other general characteristics of National Parks, Monuments, Parkways, etc.",
  "",
  "## Figures",
  "",
  "### Bird and mammal counts for Park Designations",
  "",
  "The boxplots below show the distributions of species counts by the park designation.",
  "",
  "![Bird and mammal counts by unit type](output/biodiversity_by_designation.png)",
  "",
  "The combined species was not included as it would be dominated by bird species. In the figure, we can see that National Seashores & Lakeshores have the highest median counts of bird species while National Parks have the highest counts of mammal species. We can also note that among National Parks, two data points have more bird species than any other entity. This is not unexpected, as national parks are designated to protect places of scenic value, something that species diversity contributes immensely to. The lack of species counted in trails is interesting, as the median values for both mammal and bird species seems to be 0. This is likely due to either a lack of datapoints of trails or a lack of data collection. It would follow that national parks, monuments, and lakeshores would have large data collection efforts while trails may not be seen as so important to collect this data on.",
  "",
  "### Unit-type rankings",
  "",
  "This plot more clearly shows the order of park designation's median species counts for both birds and mammals.",
  "",
  "![Unit-type species rankings](output/unit_type_species_rankings.png)",
  "",
  " As with the previous, we can see that National Parks, Seashores/Lakeshores, Recreation Areas, and Rivers/Riverways remain the top locations for mammal and bird median species counts. There isn't much variation between the two, with fairly consistent rankings for bird species and mammal species count, though the seashores/lakeshores goes down three spaces from bird to mammal counts while monuments rise three spaces. Increased bird sightings on the coastline follows from potential migration sightings or habitats. The relative increase for monuments may be because the groups it rises over (battlefields, parkways, and preserves) may be less suitable for mammals than birds.",
  "",
  "### Attendance and recorded species counts",
  "",
  "These side-by-side scatterplots compare park attendance with the counts of species. The y axis is log scaled, as many national parks have visitors on the order of millions while trails and preserves may have less than 10,000 visitors. Red lines show the least-squares estimated regression line based on the log adjusted visitors",
  "",
  "![Attendance by bird and mammal counts](output/attendance_by_species.png)",
  "",
  "We see that as both bird and mammal species density increases, the counts of visitors tends to increase, though there is wide variation. This follows as people visit parks with more natural beauty and scenic value. That can come from new species. It also stands that entities with greater mammal and bird counts would be more likely to be classified a national park, something which tends to attract more visitors. In other words, while individuals may not attend a park solely because of its biodiversity, as a consequence of the biodiversity, the NPS' classification and media around the entity could result in increased attendance. We might also notice that there is not a great difference in the distributions between bird and mammal species, and are just scaled down for mammals. This follows from the previous plot, where we can see that park designation ranking is similar for both bird and mammal counts.",
  "",
  "### PCA of National Park designations",
  "",
  paste0(
    "The interactive PCA includes only National Park designated units, since those have more name recognition than other.",
    "Points are colored by U.S. region; hover over a point to see park details.",
    "PCA was conducted using the numeric variables from the set, namely visitors in 2025, active alerts, bird species, mammal species, campground count, campsite count, areas in the part with a fee, and mean fee."
  ),
  "",
  "[Open the interactive PCA plot](output/park_pca.html)",
  "",
  "In the PCA plot, no distinct clusters form. However, we can see that some of the points on the negative side of the PC1 axis are major national parks. Yellowstone, Yosemite, Grand Canyon, Death Valley, and the Great Smoky Mountains are the furthest, but major parks are nearby. The Alaska parks are in the same area, and nearby some more secluded parks, like Dry Tortugas and Virgin Islands. In the upper right corner of the plot, we see both of the parks in Hawaii. None of these separations are systematic, but are interesting to see how the data tends to separate under PCA."
)

writeLines(report, "report.md")

message("Wrote report.md")