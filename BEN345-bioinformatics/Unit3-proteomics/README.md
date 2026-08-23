# Unit 3 — Proteomics / Mass Spectrometry Data Analysis

Downstream analysis of a mass-spectrometry proteomics experiment run through the
public Galaxy platform (MaxQuant protein identification → MSstats statistical
comparison), comparing protein expression between metastatic and RDEB (a genetic skin
condition) sample groups. These scripts pick up after the Galaxy pipeline: cleaning up
its `.tabular` outputs, identifying significant proteins, visualizing them, and
building a small interactive Shiny app to explore results.

## Files

- **BEN345 3-08 Spectral Counting Methods.Rmd** — Reads the raw MaxQuant protein
  groups table, removes contaminant (`CON`) and decoy (`REV`) rows (standard
  proteomics QC filtering), and pulls out the top 10 proteins by spectral count with
  `dplyr::top_n()`, writing them to `topProteins.csv`.
- **BEN345 3-17 Read tabular File From 3-13 Into R and Clean Data.Rmd** — Reads the
  MSstats comparison-result table, filters to proteins with adjusted p-value < 0.05,
  keeps just the protein ID / log2 fold-change / p-value columns, drops incomplete
  rows, and moves the protein ID into the row names, writing the cleaned table to
  `McNeil_significant.csv`. This is the key cleaned dataset (`mySig3`) that the next
  two scripts build on.
- **BEN345 3-18 Create Volcano Plot With Lines for p_0.05 and log2FC gt 2.Rmd** —
  Builds a volcano plot of the significant-protein table with the `EnhancedVolcano`
  package, first with default settings and then with cutoff lines drawn at p < 0.05
  and |log2FC| > 2. (Renamed from the original filename, which used literal `<`/`>`
  characters that aren't safe on all filesystems — see Notes.)
- **BEN345 Export Spreadsheet List of Significantly Differentially Expressed
  Proteins.Rmd** — Splits the significant-protein table into "up in Metastatic"
  (log2FC > 2) and "up in RDEB" (log2FC < -2) subsets and writes both to a single
  multi-sheet Excel file (`McNeil_SigProt.xlsx`) with `openxlsx`.
- **BEN345 3-20 Create You Own Shiny Web App With Sliders.Rmd** — A small
  `shiny`/`shinydashboard` app: lets a user upload their own `.tabular` MSstats
  comparison file and interactively adjust p-value and fold-change-cutoff sliders,
  live-filtering and displaying the resulting protein table.
- **BEN345 1-20 Challenge-Repeat 1-19 in R or Python.Rmd** — A repeat of an earlier
  Unit 1 challenge exercise (line/word count on a tabular dataset), filed here rather
  than under Unit 1. Uses a large public Olympic-history dataset rather than this
  unit's proteomics data — see Notes on the excluded data file.

## Data (`data/`)

- `Galaxy3-[Raw_UniProt__Protein_Groups_-_MaxQuant].tabular` — raw MaxQuant protein
  identification output, the input to `3-08`.
- `Galaxy16-[MSstats__Comparison_Result].tabular` — the MSstats statistical
  comparison output, the input to `3-17`.
- `Galaxy21-[Significant_Proteins].tabular` — a further downstream Galaxy-pipeline
  output (kept for reference; not read directly by any script here).
- `topProteins.csv` — output of `3-08`.
- `McNeil_significant.csv` — output of `3-17`; this is the on-disk equivalent of the
  `mySig3` object that `3-18` and the Excel-export script expect to already be in
  your R session (see Notes).
- `McNeil_SigProt.xlsx` — output of the Excel-export script.

## Requirements

- R
- `tidyverse`
- `EnhancedVolcano` (Bioconductor, via `BiocManager::install("EnhancedVolcano")`)
- `openxlsx`
- `shiny`, `shinydashboard`

## How to run

1. Open this `Unit3-proteomics/` folder in RStudio (or set it as your working
   directory) — all `read.*()` calls point into `data/`.
2. Run `3-08` independently to reproduce the top-10-proteins list.
3. Run `3-17` first — it produces the `mySig3` data frame that `3-18` (volcano plot)
   and the Excel-export script both depend on but do not re-read from disk
   themselves (this matches the original coursework, run as one continuous RStudio
   session). To run either of those two scripts standalone instead, add
   `mySig3 <- read.csv('data/McNeil_significant.csv', row.names = 1)` at the top.
4. `3-20` (the Shiny app) is fully self-contained — run its chunk to launch the app,
   then upload any `.tabular` file with `Protein`, `log2FC`, and `pvalue` columns
   (e.g. `data/Galaxy16-[MSstats__Comparison_Result].tabular`).
5. `1-20 Challenge` needs a large Olympics dataset that isn't included — see Notes.

## Notes on path fixes and excluded data

- Several scripts originally read paths like `'tabular/Galaxy3-...'` or
  `'csv/olympics.tsv'`, which assumed the whole `Unit 3/` project folder (with
  separate `tabular/`/`csv/` subfolders) as the working directory. All `read.*()`
  calls were updated to point into this folder's single `data/` subfolder instead.
  No analysis logic was changed.
- **`data/olympics.tsv` was excluded** (~36 MB, over this repo's size budget). It's a
  public "120 years of Olympic history" style athlete/results dataset (commonly
  distributed via Kaggle); substitute any similarly-shaped TSV/CSV at that path to run
  `1-20 Challenge`.
- **`Unit 3/raw/HeLa_AspN_pH6_HCD_1.raw`** (the original instrument raw-data file,
  ~1.6 GB) and **`Unit 3/fasta/UP000005640_9606*.fasta`** (the human reference
  proteome FASTA used upstream by the Galaxy/MaxQuant search, tens of MB) were also
  excluded for size. Neither is read by any script in this folder — they were inputs
  to the Galaxy pipeline that ran *before* these R scripts. The reference proteome
  FASTA can be re-downloaded from UniProt (proteome ID `UP000005640`, *Homo sapiens*).
- The original Unit 3 folder also contained several `.png`/`.pdf` figures (a peptide
  count plot, RDEB/metastasis heatmaps, sample confusion-matrix images). None of the
  included scripts contain code that writes a plot to a file (no `ggsave()`/`png()`
  calls), so these appear to have been exported manually from the RStudio Plots pane
  rather than produced by the scripts themselves — they were left out per the
  curation rule to skip images unless they're a clear, direct script output.
