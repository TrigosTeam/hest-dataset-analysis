# HEST Dataset Analysis Toolkit - R Package Installation Script
# Run this script to install all required R packages

# Function to install packages if not already installed
install_if_missing <- function(packages) {
  for (package in packages) {
    if (!require(package, character.only = TRUE, quietly = TRUE)) {
      cat("Installing", package, "...\n")
      install.packages(package, dependencies = TRUE)
      cat(package, "installed successfully!\n")
    } else {
      cat(package, "is already installed.\n")
    }
  }
}

# Core tidyverse packages
core_packages <- c(
  "tidyverse",    # Data manipulation and visualization
  "ggplot2",      # Advanced plotting
  "dplyr",        # Data manipulation
  "readr",        # Fast data reading
  "stringr",      # String manipulation
  "forcats",      # Factor handling
  "tidyr",        # Data tidying
  "purrr"         # Functional programming
)

# Additional visualization packages
viz_packages <- c(
  "ggpubr",       # Publication-ready plots
  "ggthemes",     # Additional themes
  "RColorBrewer", # Color palettes
  "viridis",      # Colorblind-friendly palettes
  "patchwork"     # Plot composition
)

# Statistical analysis packages
stats_packages <- c(
  "broom",        # Tidy statistical objects
  "corrplot",     # Correlation plots
  "psych",        # Psychometric analysis
  "car"           # Companion to Applied Regression
)

# Data handling packages
data_packages <- c(
  "readxl",       # Excel file reading
  "writexl",      # Excel file writing
  "jsonlite",     # JSON handling
  "yaml"          # YAML configuration
)

# All packages to install
all_packages <- c(
  core_packages,
  viz_packages,
  stats_packages,
  data_packages
)

cat("=== HEST Dataset Analysis Toolkit - R Package Installation ===\n")
cat("Installing", length(all_packages), "R packages...\n\n")

# Install packages
install_if_missing(all_packages)

# Check installation
cat("\n=== Installation Summary ===\n")
for (package in all_packages) {
  if (require(package, character.only = TRUE, quietly = TRUE)) {
    version <- packageVersion(package)
    cat("✅", package, "v", version, "\n")
  } else {
    cat("❌", package, "failed to install\n")
  }
}

cat("\n=== Installation Complete ===\n")
cat("You can now run the HEST analysis scripts!\n")

# Optional: Load core packages
cat("\nLoading core packages...\n")
library(tidyverse)
library(ggplot2)
library(dplyr)

cat("Core packages loaded successfully!\n")
cat("Ready to analyze HEST data! 🚀\n")
