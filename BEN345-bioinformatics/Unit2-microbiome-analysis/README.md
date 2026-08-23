# Unit 2 — Microbiome / Metagenomics Analysis

Analysis of shotgun-metagenomic taxonomic classification reports (Kraken2 output, run
through the public Galaxy platform ahead of these scripts) for two gut microbiome
samples referred to throughout as "consumer" and "non-consumer" (of some dietary
factor the assignment doesn't otherwise name). The R scripts pick up after Kraken2:
parsing its report format, reshaping it into plottable/analyzable tables, computing
diversity metrics, and testing for differential abundance.

## Files

- **BEN345 2-10 Reading Two Species Data Files into R and Reorganize to Make Data
  Plottable.rmd** — Reads the two samples' species-level count tables, keeps the top
  30 species by count in each (collapsing the rest into an "Other" category),
  converts counts to relative proportions, reshapes into a long/tidy format, and
  plots a stacked bar chart of species composition per sample with `ggplot2`.
- **BEN345 2-13 Phylum Bar Plot Script.rmd** — Reads the raw Kraken2 `.tabular`
  reports directly (not the pre-filtered CSVs) for both samples, filters the
  report down to phylum-level rows only (removing class/genus/lower-rank rows via
  string matching on the Kraken2 `|c`/`|g` taxonomy-rank markers), cleans up the
  taxonomy label strings, writes `consumer_phylum.csv` / `non-consumer_phylum.csv`,
  converts to proportions, and plots a phylum-level stacked bar chart.
- **BEN345 2-16 Filter All Levels.rmd** — The general-purpose version of the above:
  starting from the raw Kraken2 reports, walks down the taxonomy from species to
  phylum (species → genus → family → order → class → phylum), splitting out and
  writing a separate CSV at each rank for both samples (12 output files total).
- **BEN345 2-19 Make Your Own Shannon Diversity Calculator.rmd** — Implements the
  Shannon Diversity Index and Species Evenness from scratch (no diversity package):
  reads the consumer species-count table, computes species proportions, and
  calculates `SDI = -sum(p * log(p))` and evenness `SE = SDI / log(S)`.
- **BEN345 2-20 Differential Abundance Analysis.Rmd** — A `corncob` package tutorial
  using its bundled example inflammatory-bowel-disease (`ibd_phylo`) phyloseq
  dataset (not this course's own data) to demonstrate `differentialTest()`: testing
  which bacterial families differ significantly in abundance between two conditions
  ("activity"), with a Wald test and FDR correction, then plotting the result.

## Data (`data/`)

- `Galaxy3-[Non-consumer__kraken2_(report)].tabular`,
  `Galaxy4-[Consumer__kraken2_report_(standard)].tabular` — the raw Kraken2
  taxonomic classification reports (tab-separated, Kraken2's standard report format)
  for the two samples, exported from a Galaxy pipeline run. These are the actual
  inputs to 2-13 and 2-16.
- `consumer_species.csv`, `non-consumer_species.csv` — per-species count tables,
  read directly by 2-10 and 2-19.
- `consumer_genus.csv`, `consumer_family.csv`, `consumer_order.csv`,
  `consumer_class.csv`, `consumer_phylum.csv`, `consumer_all_tax.csv` and their
  `non-consumer_*` counterparts — the remaining per-rank tables. These are outputs
  of `2-16 Filter All Levels.rmd` (already generated, from a previous run), kept here
  as reference/example output rather than as required inputs to any script.

## Requirements

- R
- `tidyverse` (`dplyr`, `ggplot2`)
- `corncob` (installed via `devtools::install_github("bryandmartin/corncob")`)
- `phyloseq` (Bioconductor, installed via `BiocManager::install("phyloseq")`)
- `magrittr`

## How to run

1. Open this `Unit2-microbiome-analysis/` folder in RStudio (or set it as your working
   directory) — all `read.*()` calls in these scripts point into `data/`.
2. Run any `.rmd`/`.Rmd` file's chunks in order, or knit it. `2-13` and `2-16` are
   independent of each other (both start from the raw `.tabular` files); `2-10` and
   `2-19` read pre-filtered CSVs that are also included in `data/`.
3. `2-20 Differential Abundance Analysis.Rmd` is self-contained and uses only
   `corncob`'s bundled example dataset — it doesn't touch this unit's actual
   microbiome data.

## Notes on path fixes

Several scripts originally read from absolute, user-specific paths (e.g.
`'Desktop/BEN345/Unit 2 Project/Non_Consumer_Species.csv'`) or from bare filenames
that assumed a different working directory. All `read.*()` calls were updated to
point into this folder's `data/` subfolder, and two filenames were also normalized to
match the actual data files on disk (`Non_Consumer_Species.csv` /
`Consumer_Species.csv` → `non-consumer_species.csv` / `consumer_species.csv`). No
analysis logic was changed — see the "path fixed" comments left in each script for
exactly what changed and why.
