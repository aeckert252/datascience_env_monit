what is this: wüsste ich auch gerne
how do i run it 
what is in the folder 
who made it 

# Cluster hello

Bootstraps a synthetic GPP series and prints a 95% interval.

## Run
Rscript scripts/cluster_hello.R 200

## Files
scripts/  the analysis code
jobs/     Slurm job scripts
docs/     notes and templates

## Author
Anna Eckert

zusätzliche Line geaddet (A3)

A5: Anna Eckert, 06.11.2026

## Block 4: Flux data summary

Report: `reports/block4_data_summary.qmd` (rendered: `reports/block4_data_summary.html`).

### How to reproduce

1. Requirements: R, Quarto, Python 3.9-3.13 (for the FLUXNET Shuttle).
2. R packages:
   ```r
   install.packages(c("here", "readr", "dplyr", "tidyr", "ggplot2", "knitr", "maps"))
   ```
3. Download the data (not stored in Git). Put `tower_sets_block4.csv` and `get_my_towers.R` in the project folder, set `my_student` to your number and run:
   ```bash
   Rscript get_my_towers.R 07
   ```
   This creates `data/snapshots/` and `data/raw/` with five zip files.
4. Render the report:
   ```bash
   quarto render reports/block4_data_summary.qmd
   ```

The first render reads the half-hourly files from the zips and caches them in `data/processed/all_hh.rds` (takes a few minutes).

### Notes
- Towers: DE-Lnf, FI-Let, US-Kon, CN-Lch, AU-Cpr.
- DE-Lnf: `_VUT_` columns for NEE/GPP/RECO are empty in the delivered file, so `_CUT_REF` variants are used.


BLOCK 5

quarto render myproject/reports/block5_questions_ae252.qmd

Daten müssen in data/raw und data/external liegen!!

## Mid-term report: Trends and extremes in the climate of my five flux towers

Report: `reports/midterm_report.qmd` (rendered: `reports/midterm_report.html`). Helper script: `R/read_era5.R`.

### How to reproduce

1. Requirements: R (≥ 4.3) and Quarto.
2. R packages:
   ```r
   install.packages(c("here", "dplyr", "tidyr", "ggplot2", "patchwork", "knitr",
                      "trend", "modifiedmk", "lmomco", "goftest", "extRemes"))
   ```
3. Data (not stored in Git): the five FLUXNET zips in `data/raw` (`Rscript get_my_towers.R 06`, see Block 4). The report uses only the daily ERA5 file in each zip (`<SITE>_FLUXNET_ERA5_DD_1981-2025_v1.3_r1.csv`). It is read directly from the zip, or from an unzipped copy anywhere below `data/raw`.
4. Render from the project folder:
   ```bash
   quarto render reports/midterm_report.qmd
   ```
   Rendering takes about one minute (bootstrap with 2000 resamples).