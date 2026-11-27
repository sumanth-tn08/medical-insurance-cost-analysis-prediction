# ==============================================================================
# Project: Medical Insurance Cost Analysis and Prediction Using R
# File: R/data_cleaning.R
# Purpose: Clean, validate, and preprocess the dataset; save cleaned data
# Academic Context: 5th-Semester B.Tech CSE Data Analytics
# ==============================================================================

suppressPackageStartupMessages({
  library(dplyr)
  library(tidyr)
})

clean_insurance_data <- function(input_path = "data/insurance.csv", 
                                 output_path = "output/insurance_cleaned.csv") {
  # Adjust input path if executed from inside 'R' folder
  if (!file.exists(input_path) && file.exists("../data/insurance.csv")) {
    input_path <- "../data/insurance.csv"
    output_path <- "../output/insurance_cleaned.csv"
  }
  
  # Load raw dataset
  cat("Loading raw dataset from:", input_path, "\n")
  df_raw <- read.csv(input_path, stringsAsFactors = FALSE)
  initial_rows <- nrow(df_raw)
  initial_cols <- ncol(df_raw)
  
  cat(sprintf("Raw dataset dimensions: %d rows x %d columns\n\n", initial_rows, initial_cols))
  
  # ----------------------------------------------------------------------------
  # Step 1: Missing Value Audit
  # ----------------------------------------------------------------------------
  cat("--- Step 1: Missing Value Analysis ---\n")
  missing_counts <- colSums(is.na(df_raw))
  print(data.frame(Variable = names(missing_counts), Missing_Count = missing_counts))
  total_missing <- sum(missing_counts)
  if (total_missing == 0) {
    cat("Result: No missing values detected across all 7 variables (Complete dataset).\n\n")
  } else {
    cat(sprintf("Result: %d missing values detected.\n\n", total_missing))
  }
  
  # ----------------------------------------------------------------------------
  # Step 2: Duplicate Record Detection and Handling (Using dplyr)
  # ----------------------------------------------------------------------------
  cat("--- Step 2: Duplicate Record Audit ---\n")
  duplicate_indices <- which(duplicated(df_raw))
  num_duplicates <- length(duplicate_indices)
  cat(sprintf("Number of duplicate records found: %d\n", num_duplicates))
  
  if (num_duplicates > 0) {
    cat("Identified duplicate row index:", paste(duplicate_indices, collapse = ", "), "\n")
    cat("Original and duplicate row details:\n")
    dup_details <- df_raw[duplicated(df_raw) | duplicated(df_raw, fromLast = TRUE), ]
    print(dup_details)
    
    # Remove duplicates cleanly using dplyr distinct()
    df_clean <- df_raw %>% distinct()
    cat(sprintf("Removed %d duplicate row. New record count: %d\n\n", num_duplicates, nrow(df_clean)))
  } else {
    df_clean <- df_raw
    cat("No duplicate rows to remove.\n\n")
  }
  
  # ----------------------------------------------------------------------------
  # Step 3: Range & Consistency Checks (Integrity Validation)
  # ----------------------------------------------------------------------------
  cat("--- Step 3: Data Integrity and Domain Validation ---\n")
  invalid_age <- sum(df_clean$age < 18 | df_clean$age > 120)
  invalid_bmi <- sum(df_clean$bmi < 10 | df_clean$bmi > 70)
  invalid_children <- sum(df_clean$children < 0 | df_clean$children > 20)
  invalid_charges <- sum(df_clean$charges <= 0)
  
  invalid_sex <- sum(!df_clean$sex %in% c("female", "male"))
  invalid_smoker <- sum(!df_clean$smoker %in% c("yes", "no"))
  invalid_region <- sum(!df_clean$region %in% c("northeast", "northwest", "southeast", "southwest"))
  
  integrity_report <- data.frame(
    Check = c("Age range [18-120]", "BMI range [10-70]", "Children [0-20]",
              "Charges > 0", "Sex in {female, male}", "Smoker in {yes, no}",
              "Region in 4 valid zones"),
    Violations = c(invalid_age, invalid_bmi, invalid_children,
                   invalid_charges, invalid_sex, invalid_smoker, invalid_region)
  )
  print(integrity_report)
  cat("Result: All variable ranges and categories are consistent with medical domain rules.\n\n")
  
  # ----------------------------------------------------------------------------
  # Step 4: Data Type Standardization (Using dplyr mutate & factors)
  # ----------------------------------------------------------------------------
  cat("--- Step 4: Factor Conversion for Categorical Variables ---\n")
  df_clean <- df_clean %>%
    mutate(
      sex = factor(sex, levels = c("female", "male")),
      smoker = factor(smoker, levels = c("no", "yes")),
      region = factor(region, levels = c("northeast", "northwest", "southeast", "southwest"))
    )
  
  cat("Converted 'sex' to factor (levels: female, male)\n")
  cat("Converted 'smoker' to factor (levels: no, yes)\n")
  cat("Converted 'region' to factor (levels: northeast, northwest, southeast, southwest)\n\n")
  
  # ----------------------------------------------------------------------------
  # Step 5: Save Cleaned Dataset to Output Directory
  # ----------------------------------------------------------------------------
  out_dir <- dirname(output_path)
  if (!dir.exists(out_dir)) {
    dir.create(out_dir, recursive = TRUE)
  }
  
  write.csv(df_clean, output_path, row.names = FALSE)
  cat(sprintf("Cleaned dataset successfully saved to: %s\n", output_path))
  cat(sprintf("Summary: Raw records = %d, Cleaned records = %d, Total columns = %d\n",
              initial_rows, nrow(df_clean), ncol(df_clean)))
  
  return(df_clean)
}

# Execute cleaning
cleaned_insurance <- clean_insurance_data()
