# B.S. Biology/Biotechnology — Coding Projects

A collection of R coursework and coding projects from my undergraduate B.S. in
Biology/Biotechnology at Endicott College. This repo focuses specifically on the
programming/data-analysis side of the degree — statistical computing, bioinformatics
pipelines, and a student-designed lab experiment analyzed in R.

Graduate bioinformatics work (M.S. Bioinformatics) is published separately.

## Projects

- **[BIO320L-kill-curve-assay/](BIO320L-kill-curve-assay/)** — A student-designed
  dose-response experiment (BIO320L, Molecular Biology Lab) testing how the
  antibiotic G418 affects yeast growth, analyzed with one-way ANOVA and visualized
  in `ggplot2`.
- **[BEN345-bioinformatics/](BEN345-bioinformatics/)** — Coursework from an
  undergraduate bioinformatics course spanning R fundamentals, microbiome/metagenomics
  analysis, proteomics/mass-spec data analysis, and genomics (Ensembl BioMart SNP
  queries).
- **[MTH138-probability-statistics/](MTH138-probability-statistics/)** — Original
  practice work, pre-class activities, and a final assessment from an intro
  probability and statistics course taught in R.

Each project folder has its own README with more detail, required R packages, and
instructions for running the code.

## A note on this repo

This is a cleaned-up, curated version of coursework originally scattered across
project folders on my computer — not a live archive. Where scripts hardcoded
absolute file paths specific to my machine, I rewrote them to relative paths so they
run for anyone; the underlying analysis, statistical methods, and results were left
unchanged. Large reference/raw data files (public reference genomes, raw instrument
output, etc.) and non-code material (photos, screenshots, written reports) were left
out — see individual project READMEs for specifics on what was excluded and why.
