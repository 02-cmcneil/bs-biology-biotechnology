# Unit 1 — Intro to R

Early R fundamentals exercises from BEN345 (Bioinformatics), Spring 2024, each done as
a separate RStudio ("Posit") Cloud project and exported/recovered into its own
subfolder here.

## Subfolders

- **intro-to-R/** (lesson 1.5) — Reading an Excel file with `readxl`, subsetting
  columns, writing a CSV. Data: Spotify chart spreadsheet.
- **intro-to-data-cars/** (lesson 1.6) — `subset()` practice on the built-in `mtcars`
  dataset.
- **merging-subsetting-dataframes/** (lesson 1.7) — Merging two gene/phenotype tables
  by a shared ID column and subsetting by phenotype.
- **merge-subset-by-pvalue/** (lesson 1.8) — First BioMart exercise: querying Ensembl
  for SNP p-values and filtering to significant results.
- **boolean-filters/** (lesson 1.9) — Boolean vectors, string matching with `grepl()`,
  and filtering with logical vectors (genotype data).
- **ape-tree-reading/** (lesson 1.11) — Reading and plotting a phylogenetic tree
  (Newick format) with the `ape` package.
- **intro-to-tidyverse/** (lesson 1.12) — `dplyr`/`tidyr` basics on the `iris` dataset
  (`filter`, `arrange`, `gather`).
- **intro-to-ggplot/** (lesson 1.13) — Building a tidy data frame and plotting it with
  `ggplot2`.

## A note on how this material was recovered

These eight projects were originally exported from Posit Cloud (RStudio Cloud) as
`.zip` archives. None of the archives contained a saved `.R`/`.Rmd` file — RStudio
Cloud only exported the data files, an empty `.Rhistory`, and RStudio project
metadata. The actual code for every exercise here was recovered from RStudio's
unsaved-editor-buffer cache, stored inside each project's
`.Rproj.user/<id>/sources/session-<id>/<hash>-contents` files (this is where RStudio
autosaves the contents of open, unsaved editor tabs). That cache is the only reason
this code still exists in readable form; it has not been altered beyond the path fixes
described in each subfolder's README.

## Requirements

Varies by subfolder — see each subfolder's own README. Across all eight: base R,
`readxl`, `tidyverse` (`dplyr`/`tidyr`/`ggplot2`), `biomaRt` (Bioconductor), and `ape`.

## How to run

Open the relevant subfolder in RStudio (so it becomes the working directory) and run
the script/notebook top to bottom, or knit the `.Rmd` files.
