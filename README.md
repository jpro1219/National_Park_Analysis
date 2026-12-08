# National Parks Data Science Final Project

This project explores U.S. National Park Service Areas using data related to wildlife, campgrounds, entrance-fees, visitors, and park information. Figures including an overview of the bird/mammal populations, a plot of vistors to species counts, and a PCA plot are generated.

## Data

Data is sourced from the park-atlas-data GitHub repository and includes the following files:

- `parks.csv`
- `wildlife_checklist_counts.csv`
- `campgrounds.csv`
- `entrance_fees.csv`

Source files are stored in `data/`. Prepared datasets are in `data/derived/`

## Running the project

Build the image and make the report with the following:

docker build -t parks-project .

docker run --rm --mount "type=bind,source=$($PWD.Path),target=/project" -w /project parks-project make report

## Outputs

- Final report: `report.md`
- Bird/mammal counts by park designation: `output/biodiversity_by_designation.png`- `campgrounds.csv`
- Visitor counts by bird/mammal counts: `output/attendance_by_species.png`
- Bird/mammal count rankings by designation: - `output/unit_type_species_rankings.png`
- Interactive PCA: - `output/park_pca.html`