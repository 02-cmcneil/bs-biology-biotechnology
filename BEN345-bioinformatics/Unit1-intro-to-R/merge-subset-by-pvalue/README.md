# Merge Datasets and Subset by p-value

## What this does
`1.8_Merge_Datasets_and_Subsets_by_p-values.Rmd` reads a list of 100 SNP rsids
(`First100SNPs.csv`), queries Ensembl's BioMart SNP database (`biomaRt` package,
`ENSEMBL_MART_SNP` / `hsapiens_snp` dataset) to pull back a p-value for each SNP,
merges the BioMart results back onto the original SNP table, and filters down to the
"significant" SNPs (p < 1E-10), writing them to `sigDF.csv`. This is the first BioMart
exercise in the course and a preview of the Unit 4 genomics work.

## Course context
Written for BEN345 (Bioinformatics), Spring 2024, lesson 1.8. Originally an RStudio
("Posit") Cloud project.

## Requirements
- R
- `BiocManager` and `biomaRt` (Bioconductor package — installed via
  `BiocManager::install("biomaRt")`)
- Internet access (queries the live Ensembl BioMart web service)

## How to run
1. Open this folder in RStudio (or set it as your working directory).
2. Run `1.8_Merge_Datasets_and_Subsets_by_p-values.Rmd` top to bottom. It reads
   `First100SNPs.csv` from this folder and writes `sigDF.csv` here.

## Notes
- No source file was ever exported from Posit Cloud for this project (only an empty
  `.Rhistory` and project metadata). This content was recovered from RStudio's
  unsaved-editor-buffer cache. It already used relative, bare filenames, so no path
  fixes were needed.
- The recovered `.Rmd` has some duplicated lines both inside and outside the code
  chunks (an artifact of how the student was drafting it in the Posit Cloud editor —
  each step appears once as a bare line and again inside a fenced ```` ```{r} ```` block).
  This is preserved exactly as recovered per the curation rule against altering
  analysis logic; the fenced-chunk versions are the ones that actually execute when
  knitting.
