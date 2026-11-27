# ==============================================================================
# Project: Medical Insurance Cost Analysis and Prediction Using R
# File: R/import_data.R
# Purpose: Import and initially inspect the Medical Insurance dataset
# Academic Context: 5th-Semester B.Tech CSE Data Analytics
# ==============================================================================

# Function to safely locate and import the dataset
import_insurance_data <- function(filepath = "data/insurance.csv") {
  # Adjust path if script is run from inside the 'R' directory
  if (!file.exists(filepath) && file.exists("../data/insurance.csv")) {
    filepath <- "../data/insurance.csv"
  }
  
  if (!file.exists(filepath)) {
    stop(paste("Dataset file not found at:", filepath))
  }
  
  message("Importing dataset from: ", filepath)
  insurance_data <- read.csv(filepath, stringsAsFactors = FALSE)
  return(insurance_data)
}

# --- Main Execution Block ---
# Import the dataset
insurance <- import_insurance_data()

cat("\n==================================================\n")
cat("      1. FIRST FEW RECORDS (head)\n")
cat("==================================================\n")
print(head(insurance))

cat("\n==================================================\n")
cat("      2. DATASET DIMENSIONS (dim)\n")
cat("==================================================\n")
dims <- dim(insurance)
cat(sprintf("Rows: %d | Columns: %d\n", dims[1], dims[2]))

cat("\n==================================================\n")
cat("      3. DATA STRUCTURE AND TYPES (str)\n")
cat("==================================================\n")
str(insurance)

cat("\n==================================================\n")
cat("      4. DESCRIPTIVE SUMMARY (summary)\n")
cat("==================================================\n")
print(summary(insurance))

cat("\n==================================================\n")
cat("      5. COLUMN NAMES & STORAGE MODES\n")
cat("==================================================\n")
for (col in names(insurance)) {
  cat(sprintf("  - %-12s : %-10s (class: %s)\n", col, typeof(insurance[[col]]), class(insurance[[col]])))
}
cat("\nImport and initial exploration completed successfully.\n")
