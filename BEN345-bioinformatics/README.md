# BEN345 — Bioinformatics

Coursework from BEN345 (Bioinformatics), Endicott College, Spring 2024 — an
undergraduate course covering the R skills needed for four kinds of biological data
analysis, taught as a sequence of guided in-class exercises (each numbered, e.g.
"2-19", corresponding to a specific class session).

## Units

- **[Unit1-intro-to-R/](Unit1-intro-to-R/)** — R fundamentals: reading spreadsheets,
  subsetting/merging data frames, boolean filtering, an early BioMart query, the
  tidyverse (`dplyr`/`tidyr`), `ggplot2`, and reading/plotting phylogenetic trees with
  `ape`. Eight short exercises, each in its own subfolder.
- **[Unit2-microbiome-analysis/](Unit2-microbiome-analysis/)** — Microbiome /
  metagenomics analysis: parsing Kraken2 shotgun-metagenomics taxonomic
  classification reports, building taxonomic composition bar plots at every rank
  (species → phylum), computing the Shannon Diversity Index from scratch, and a
  `corncob` differential-abundance-testing tutorial.
- **[Unit3-proteomics/](Unit3-proteomics/)** — Proteomics / mass spectrometry:
  cleaning MaxQuant protein-identification output, spectral counting, working with
  MSstats differential-expression results, volcano plots (`EnhancedVolcano`),
  exporting significant proteins to Excel, and a small interactive Shiny app for
  exploring MSstats results.
- **[Unit4-genomics-biomart/](Unit4-genomics-biomart/)** — Genomics / BiomaRt SNP
  analysis: querying Ensembl's BioMart SNP database for phenotype associations,
  filtering by phenotype description, and cross-referencing risk alleles against a
  personal 23andMe-style genotype file to find matching SNPs — a personal-genomics
  style pipeline built step by step across ~7 class sessions.

Together the four units trace a typical undergraduate bioinformatics arc: general R
competency first, then three domain-specific applications (microbiome, proteomics,
genomics) that each pair a public bioinformatics pipeline (Galaxy, Ensembl BioMart)
with R for the downstream statistics and visualization.

## Curation notes

This repository is a cleaned-up copy of the original coursework, prepared for a
public portfolio. In general:

- Any hardcoded, user-specific absolute file path (e.g. `/Users/collinmcneil/...` or
  `~/Desktop/BEN345/...`) was rewritten to a relative path, assuming each script is
  run with its own containing folder as the R working directory. No analysis logic,
  statistical methods, or plot aesthetics were changed — see each unit's README for
  the specific fixes made in that unit's scripts.
- Files larger than ~5 MB were excluded (raw mass-spec instrument output, full
  reference-genome/proteome FASTA files, a full-genome SNP genotype export, a large
  public Olympics dataset, and one large course dataset). Each unit's README notes
  exactly what was excluded, why, and where an equivalent file could be sourced from
  (e.g. UniProt for the human reference proteome). A comment was added in each script
  at the relevant `read.*()` call noting the exclusion.
- Standalone photos and screenshots (SNPedia graphics, a personal report cover
  letter, manually-exported plot images with no corresponding plot-saving code in any
  script) were left out; only R/Rmd source and the small data tables the scripts
  actually work with are included.
- Unit 1's material was originally eight separate Posit Cloud (RStudio Cloud)
  projects. None of the exported `.zip` archives contained a saved script file —
  only data, an empty `.Rhistory`, and RStudio project metadata were exported. The
  actual R code for all eight exercises was recovered from RStudio's
  unsaved-editor-buffer autosave cache inside each project's `.Rproj.user` folder,
  which is the only place it still existed. See `Unit1-intro-to-R/README.md` for
  detail.

## Author

Collin McNeil, B.S. Biology/Biotechnology.
