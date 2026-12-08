SHELL := /bin/bash -l

.PHONY: clean report

clean:
	rm -rf data/derived
	rm -rf figures
	rm -rf output
	rm -f report.md

data/derived/park_analysis.csv: data/parks.csv data/entrance_fees.csv data/campgrounds.csv data/wildlife_checklist_counts.csv scripts/data_preparation.R
	mkdir -p data/derived
	Rscript scripts/data_preparation.R

output/biodiversity_by_designation.png: data/derived/park_analysis.csv scripts/biodiversity_boxplots.R
	mkdir -p output
	Rscript scripts/biodiversity_boxplots.R

data/derived/species_plot_data.csv: data/derived/park_analysis.csv scripts/plotting_diversity.R
	mkdir -p data/derived
	Rscript scripts/plotting_diversity.R

output/attendance_by_species.png: data/derived/species_plot_data.csv scripts/biodiversity_visitor_scatter.R
	mkdir -p output
	Rscript scripts/biodiversity_visitor_scatter.R

data/derived/ranked_species.csv: data/derived/park_analysis.csv scripts/calculations.R
	mkdir -p data/derived
	Rscript scripts/calculations.R

data/derived/line_data.csv: data/derived/ranked_species.csv scripts/connecting_species.R
	Rscript scripts/connecting_species.R

output/unit_type_species_rankings.png: data/derived/ranked_species.csv data/derived/line_data.csv scripts/plot_rankings.R scripts/species_to_x.R
	mkdir -p output
	Rscript scripts/plot_rankings.R

data/derived/PCA_calculations.stamp: data/derived/park_analysis.csv scripts/PCA_calculations.R
	mkdir -p data/derived
	Rscript scripts/PCA_calculations.R
	touch data/derived/PCA_calculations.stamp

output/park_pca.html: data/derived/PCA_calculations.stamp scripts/PCA_figure.R scripts/states_region.R
	mkdir -p output
	Rscript scripts/PCA_figure.R

report.md: output/biodiversity_by_designation.png output/attendance_by_species.png output/unit_type_species_rankings.png output/park_pca.html scripts/report.R
	Rscript scripts/report.R

report: report.md