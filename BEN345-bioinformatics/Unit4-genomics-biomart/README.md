# Unit 4 — Genomics / BiomaRt SNP Analysis

A step-by-step personal-genomics-style exercise using the `biomaRt` package to query
Ensembl's BioMart SNP database (`ENSEMBL_MART_SNP`, `hsapiens_snp` dataset), working
up from a small list of 100 SNP rsids to a full 23andMe-style genotype file, filtering
for phenotype associations (specifically autism-related phenotypes, as the class
example), and cross-referencing associated risk alleles against actual genotypes.

## Files (run roughly in this order)

- **BEN345 4-07 BiomaRt for SNP Data.Rmd** — Introduces `biomaRt`: lists available
  marts/datasets/filters/attributes, then queries BioMart for phenotype name, minor
  allele, and risk allele for the 100 rsids in `First100SNPs.csv`, writing results to
  `First100_McNeil.csv`.
- **BEN345 4-08 Find Phenotype Options in R.Rmd** — Reads the full BioMart phenotype
  name list (`phenotype_options.csv`) and uses a case-insensitive regex with
  `str_detect()` to find every phenotype containing "autism", writing matches to
  `FilteredPhenotypes_McNeil.csv`.
- **BEN345 4-09 Customize BiomaRt Using Phenotype Filter.Rmd** — Uses the filtered
  autism-related phenotype list as a BioMart *filter* value (`phenotype_description`)
  to search directly for SNPs associated with those phenotypes, and counts the unique
  SNPs found (`McNeil_unique.csv`).
- **BEN345 4-10 Customize BiomaRt Attributes.Rmd** — A more careful version of 4-09:
  splits the phenotype search into exact-case variants ("Autism"/"autism"/"AUTISM")
  to keep each BioMart query under the service's timeout, requests a richer set of
  attributes (gene, clinical significance, risk allele), combines and de-duplicates
  the results, writing `McNeil_custom_SNPs.csv` and `McNeil_custom_attributes.csv`.
- **BEN345 4-11.Rmd** — Merges the student's own full genome-wide genotype export
  against the BioMart attribute results from 4-10 (by rsid), producing `myMerge.csv` —
  every autism-associated SNP the BioMart search found, annotated with the student's
  own genotype at that position.
- **BEN345 4-12.Rmd** — Filters `myMerge.csv` down to only the SNPs where the
  student's genotype actually contains the BioMart-reported risk allele (string
  matching the risk-allele letter against the genotype column row by row), manually
  re-adds one specific SNP (`rs8453`) that the automated filter drops, and writes the
  final list to `filteredGenotype.csv`.
- **BEN345 4-13.Rmd** — A single consolidated "recap" notebook that re-runs the full
  4-08 → 4-12 pipeline in one file, with all the `write.csv()`/`library()` calls from
  the individual steps commented out (this was the final review pass once 8+
  qualifying SNPs had already been found — see its closing notes).

## Data (`data/`)

- `First100SNPs.csv`, `First100_rsid.csv` — the starting 100-SNP genotype table (and
  a plain list of just its rsids), input to `4-07`.
- `phenotype_options.csv` — the full BioMart phenotype-name reference list, input to
  `4-08`, `4-09` (via `4-10`'s and `4-13`'s re-reads), and `4-10`.
- `FilteredPhenotypes_McNeil.csv` — output of `4-08`, input to `4-09`/`4-13`.
- `McNeil_unique.csv` — output of `4-09` (kept for reference).
- `McNeil_custom_SNPs.csv`, `McNeil_custom_attributes.csv` — outputs of `4-10`;
  `McNeil_custom_attributes.csv` is also the input to `4-11`.
- `myMerge.csv` — output of `4-11`, input to `4-12`.
- `filteredGenotype.csv` — output of `4-12`, the exercise's final result.

All of the above are small (under ~600 KB) and, per this repo's curation instructions,
are course exercise/sample data rather than sensitive personal genetic information —
they're included in full.

## Requirements

- R
- `tidyverse` (`dplyr`, `stringr`)
- `biomaRt` (Bioconductor, via `BiocManager::install("biomaRt")`)
- Internet access (all `getBM()` calls query the live Ensembl BioMart web service)

## How to run

1. Open this `Unit4-genomics-biomart/` folder in RStudio (or set it as your working
   directory) — all `read.*()` calls point into `data/`.
2. Run `4-07` and `4-08` independently — each only needs files already in `data/`.
3. Run `4-09` and `4-10` after `4-08` (they read its `FilteredPhenotypes_McNeil.csv` /
   `phenotype_options.csv` outputs, already provided in `data/` either way).
4. `4-11` needs a full-genome genotype file at `data/FormattedSNPS.csv`, which is
   **not included** (see Notes) — supply your own to run this step.
5. `4-12` reads `4-11`'s `myMerge.csv` output (included in `data/`), so it can run on
   its own.
6. `4-13` recaps the whole pipeline in one notebook; its final write calls are
   commented out, so knitting it reproduces the intermediate objects without
   overwriting the provided CSVs.

## Notes on path fixes and excluded data

- Most scripts originally read from an absolute, user-specific path,
  `"~/Desktop/BEN345/Unit 4/csv/..."` (or, for `4-12`, `.../BEN345 Rproj 2/...`). All
  of these were changed to relative paths into this folder's `data/` subfolder. No
  analysis logic was changed.
- **`data/FormattedSNPS.csv` was excluded** (~31 MB, over this repo's size budget).
  It was the student's full genome-wide 23andMe-style genotype export — same shape as
  `First100SNPs.csv` (`rsid, chromosome, position, genotype`) but for the whole
  genome instead of the first 100 SNPs. It's read by `4-11` and `4-13`; substitute
  your own 23andMe-formatted raw-data export (or any similarly-shaped SNP genotype
  table) at that path to run those steps.
- The `png:pdf/` folder in the original coursework contained SNPedia screenshot
  graphics and a personal "Genomics Report" cover letter PDF used in a written
  assignment deliverable, not generated by any of these scripts — these were left out
  per the curation rules against publishing screenshots/personal report documents.
