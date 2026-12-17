# Run at project root. Set REGENERATE=yes for the full simulation.
source("R/01_probability_model.R",local=TRUE)
if (Sys.getenv("REGENERATE")=="yes") {
  source("R/02_monte_carlo.R",local=TRUE)
  source("tests/awards.R",local=TRUE)
}
source("R/03_economic_analysis.R",local=TRUE)
source("R/04_risk_analysis.R",local=TRUE)
source("R/05_sensitivity_analysis.R",local=TRUE)
source("tests/results.R",local=TRUE)
dir.create("data/results",recursive=TRUE,showWarnings=FALSE)
write.csv(economics,"data/results/economics.csv",row.names=FALSE)
write.csv(grid,"data/results/grid.csv",row.names=FALSE)
write.csv(data.frame(profit=closing,reserve=reserve),"data/results/paths.csv",row.names=FALSE)
if (interactive() && !isTRUE(getOption("knitr.in.progress"))) print(results)
if (sys.nframe()==0) {
  print(results)
  source("R/06_visualizations.R")
}
