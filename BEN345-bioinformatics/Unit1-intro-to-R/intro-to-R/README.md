# Intro to R (with Spotify chart data)

## What this does
`1.5_Intro_to_R.R` reads an Excel spreadsheet of Spotify chart data
(`SpotifyChartsFebruary8.xlsx`), keeps just the first four columns, and writes the
result out to `McNeil.csv`. A first exercise in reading a real-world file format into
R and exporting a cleaned-up subset — the core read/subset/write loop the rest of the
course builds on.

`McNeil.csv` (already generated) is included so you can see the expected output
without running the script.

## Course context
Written for BEN345 (Bioinformatics), Spring 2024, lesson 1.5. Originally an RStudio
("Posit") Cloud project.

## Requirements
- R
- `readxl` package

## How to run
1. Open this folder in RStudio (or set it as your working directory).
2. Run `1.5_Intro_to_R.R` top to bottom. It reads `SpotifyChartsFebruary8.xlsx` from
   the current folder and writes `McNeil.csv` here.

## Notes
- The original script read the spreadsheet from a Posit Cloud subfolder
  (`"Unit 1/SpotifyChartsFebruary8.xlsx"`). No source `.R` file was ever exported from
  Posit Cloud for this project — RStudio never wrote it to disk as a saved file, only
  the data files and an empty `.Rhistory` were included in the project export. The
  actual code was recovered from RStudio's unsaved-editor-buffer cache
  (`.Rproj.user/.../sources/`), which is the only place it still existed. The path was
  flattened to `"SpotifyChartsFebruary8.xlsx"` so the script runs with this folder as
  the working directory. No analysis logic was changed.
