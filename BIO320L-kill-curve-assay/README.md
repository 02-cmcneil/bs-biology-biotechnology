# BIO320L Kill Curve Assay

A student-designed research project from **BIO320L (Molecular Biology Lab)** at Endicott College,
Spring 2024. This repository contains the R analysis code and underlying data from a
dose-response ("kill curve") experiment testing how different concentrations of the antibiotic
**G418** affect yeast cell growth and survival over time.

## Background

A kill curve / dose-response assay establishes how the effect of a drug scales with its
concentration — here, by tracking yeast cell confluence (surface coverage) over an 8-day time
course under a control condition and several G418 doses, and by comparing final cell density
across those same treatment groups. G418 is a selection antibiotic commonly used in molecular
biology to kill cells that lack a resistance gene, so this assay characterizes the dose at which
the drug meaningfully suppresses growth versus doses that are too low (cells keep growing) or
needlessly high. The results were analyzed in R using summary statistics, one-way ANOVA, and
(where indicated) Tukey's HSD post-hoc test, and visualized with `ggplot2`.

## Contents

- **`figure-2/`** — Confluence over time for each G418 concentration (the core "kill curve" line
  plot: % confluence vs. day, one line per dose, with mean ± 2 SD error bars).
- **`figure-3/`** — Day 7 (endpoint) cell density compared across treatment groups via one-way
  ANOVA, visualized as a bar chart with error bars; includes an earlier exploratory ANOVA/Tukey
  HSD pass alongside the final version.
- **`aov-lesson/`** — An interactive `learnr` tutorial on running and interpreting one-way ANOVA
  and Tukey HSD in R, completed as preparation for the statistical methods used in `figure-3/`
  (uses an independent plant-pathology dataset, not the kill curve data).

Each subfolder has its own README with details on what the script does, required R packages, and
how to run it.

## Notes on this curation

This repo is a cleaned-up copy of the original coursework project folder, prepared for portfolio
purposes. Photographs/microscopy images from the project (a "figure 1" set of cell-culture
micrographs) were intentionally excluded, along with IDE caches, knitted HTML output, screenshots,
and Word documents — only the R scripts/R Markdown files and the CSV data they read were kept.
Scripts that originally hardcoded absolute file paths (e.g. pointing to a specific user's Desktop)
were edited to use relative paths so they run for anyone from within their own subfolder; no
analysis logic, statistical methods, variable names, or plot aesthetics were changed. See each
subfolder's README for specifics, including one small pre-existing bug in `figure-3/BIO320L Figure
3.R` (an undefined variable in one `aov()` call) that was left untouched per that same rule — use
the corresponding `.Rmd` file for a working version of that step.
