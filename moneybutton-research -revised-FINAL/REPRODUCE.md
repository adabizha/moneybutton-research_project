# Reproduce the published baseline

Extract the whole directory. Open MoneyButton.Rproj in RStudio. Run commands from its root. The numerical analysis uses base R 4.x.

1. In the R console run `source("run_analysis.R"); print(results)`. This reads the supplied sample, resamples 10,000 months with seed 456 and checks published benchmarks. In a terminal, `Rscript run_analysis.R` also creates a diagnostic PDF.
2. To regenerate all 100 million entries, run `REGENERATE=yes Rscript run_analysis.R` in a Mac terminal. The script uses seed 123 and checks the regenerated results against the CSV before proceeding. This is slower. The archive uses the original column name jackpot for the $100 Exact prize and ten_dollar for the $10 Jackpot prize.
3. To independently rebuild figures, run `python3 -m pip install numpy matplotlib` and `python3 check.py`. This reads the fixed sample and reproduces the R resampling stream for this specific sample size and seed. It exports publication figures and tables. The R and Python exports can differ in numeric formatting.
4. To edit the paper, open MoneyButton.qmd with Quarto and R packages knitr and rmarkdown. Render HTML for review. PDF rendering requires a TeX installation. The published PDF is separately typeset. The manuscript checks the analysis at render time but its tables, figures and written values are publication snapshots. If you change assumptions, also update the exported graphics, text and reference checks.

## Data dictionary

Each row of the input CSV is a simulated UTC day. The first five columns hold dollar awards by slot, followed by total payout, day index and cumulative mean. Data/results contains the five advertising scenarios, a 2,052-row participation grid and 10,000 simulated paths (closing profit and starting cash needed). All dollar figures are USD. Loss rates are fractions.

The submission timing comparison uses analytical moments. The Sunday scenario assumes all entrants qualify. Routines use independent uniform seconds as a statistical approximation, with no production secrets needed. The probability model uses ordinary absolute distance, not circular time.

The archived CSV and Python cross-check were verified during preparation. Run the R and Quarto steps locally before public release.
