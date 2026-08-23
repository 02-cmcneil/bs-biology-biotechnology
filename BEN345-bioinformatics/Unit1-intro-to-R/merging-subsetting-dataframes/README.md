# Merging and Subsetting Dataframes

## What this does
`1.7_Merging_and_Subsetting_Dataframes.Rmd` reads two chicken-genetics style tables
that share a `Gene.stable.ID` column — `Phenotype.csv` (gene-to-phenotype
descriptions) and `Transcripts.csv` (gene transcript data) — merges them with
`merge()`, then uses `subset()` to pull out just the rows for two phenotypes
("Duplex comb" and "Frizzle"), writing each subset to its own CSV
(`myDuplexcomb.csv`, `myFrizzle.csv`).

## Course context
Written for BEN345 (Bioinformatics), Spring 2024, lesson 1.7. Originally an RStudio
("Posit") Cloud project.

## Requirements
- R (base only — `read.csv`, `merge`, `subset`, `write.csv`)

## How to run
1. Open this folder in RStudio (or set it as your working directory).
2. Run `1.7_Merging_and_Subsetting_Dataframes.Rmd` top to bottom. It reads
   `Phenotype.csv` and `Transcripts.csv` from this folder and writes
   `myDuplexcomb.csv` / `myFrizzle.csv` here.

## Notes
- No source file was ever exported from Posit Cloud for this project (only an empty
  `.Rhistory` and project metadata). This content was recovered from RStudio's
  unsaved-editor-buffer cache. It already used relative, bare filenames, so no path
  fixes were needed.
