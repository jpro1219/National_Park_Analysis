FROM rocker/verse:latest

USER root

RUN Rscript -e "install.packages(c('plotly'), repos='https://cloud.r-project.org')"

WORKDIR /project