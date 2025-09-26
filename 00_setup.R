  
  # ======================================================
  # Appendix A — Setup
  # Section: Global options and library setup
  # Purpose: Define reproducible environment and load required packages
  # ======================================================
  
  # --- 1) Global options ---
  options(stringsAsFactors = FALSE, scipen = 999) 
  # Prevent automatic conversion of strings to factors 
  # and disable scientific notation for better readability.
  
  set.seed(123) 
  # Ensure reproducibility of random processes (e.g., train/test splits).
  
  # --- Core Libraries (Data Wrangling & Project Management) ---
  suppressPackageStartupMessages({
    library(tidyverse)    # For dplyr, ggplot2, tidyr, etc.
    library(data.table)   # For fread()
    library(here)         # For safe file paths
    library(lubridate)    # For date handling (host_since)
  })
  
  # --- Modeling Libraries ---
  suppressPackageStartupMessages({
    library(caret)        # Unified ML framework (model training, confusionMatrix)
    library(MASS)         # Variable selection with stepAIC()
    library(randomForest) # Random forest implementation
    library(C50)          # C5.0 decision tree models
    library(kknn)         # k-nearest neighbors
    library(car)          # Regression diagnostics (e.g., VIF for multicollinearity)
    library(lmtest)       # Statistical tests (e.g., Breusch–Pagan for heteroskedasticity)
  })
  
  # --- Visualization & Reporting ---
  suppressPackageStartupMessages({
    library(sf)           # For plotting geospatial data (your map)
    library(ggrepel)      # For non-overlapping labels on your map
    library(corrplot)     # For correlation matrix plots
    library(knitr)        # For knitting R Markdown
    library(kableExtra)   # For nicer tables in R Markdown
    library(scales)       # Scale transformations (e.g., axis formatting)
    library(flextable)    # Flexible and publication-ready tables
    library(sandwich)     # Robust covariance matrix estimators
    library(dplyr)        # Data wrangling (also part of tidyverse, but loaded explicitly)
    library(broom)        # Convert model objects into tidy data frames
    library(webshot2)     # Save HTML tables/plots as images (screenshots)
  })
  
  message("Setup loaded. Libraries, options, and seed are ready.")
  
  
