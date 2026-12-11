# Installs the CRAN packages used in this repository.
pkgs <- c("ggplot2", "gridExtra", "reshape2")
missing <- setdiff(pkgs, rownames(installed.packages()))
if (length(missing)) install.packages(missing)
