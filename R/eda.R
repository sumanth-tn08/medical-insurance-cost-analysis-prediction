# ==============================================================================
# Project: Medical Insurance Cost Analysis and Prediction Using R
# File: R/eda.R
# Purpose: Exploratory Data Analysis (EDA) - Descriptive Statistics & Relationships
# Academic Context: 5th-Semester B.Tech CSE Data Analytics
# ==============================================================================

suppressPackageStartupMessages({
  library(dplyr)
  library(tidyr)
})

# Helper function to compute comprehensive univariate stats for a numeric vector
compute_numeric_stats <- function(x, var_name = "Variable") {
  data.frame(
    Variable = var_name,
    Count    = length(x),
    Mean     = round(mean(x, na.rm = TRUE), 2),
    Median   = round(median(x, na.rm = TRUE), 2),
    SD       = round(sd(x, na.rm = TRUE), 2),
    Min      = round(min(x, na.rm = TRUE), 2),
    Q1       = round(quantile(x, 0.25, na.rm = TRUE), 2),
    Q3       = round(quantile(x, 0.75, na.rm = TRUE), 2),
    Max      = round(max(x, na.rm = TRUE), 2),
    IQR      = round(IQR(x, na.rm = TRUE), 2)
  )
}

# Main EDA execution function
run_eda <- function(data_path = "output/insurance_cleaned.csv") {
  # Path adjustment
  if (!file.exists(data_path)) {
    if (file.exists("../output/insurance_cleaned.csv")) {
      data_path <- "../output/insurance_cleaned.csv"
    } else if (file.exists("data/insurance.csv")) {
      data_path <- "data/insurance.csv"
    } else {
      data_path <- "../data/insurance.csv"
    }
  }
  
  df <- read.csv(data_path, stringsAsFactors = TRUE)
  cat(sprintf("Loaded dataset with %d observations and %d variables.\n\n", nrow(df), ncol(df)))
  
  # ----------------------------------------------------------------------------
  # 1. Univariate Analysis: Numeric Variables
  # ----------------------------------------------------------------------------
  cat("====================================================================\n")
  cat("          1. NUMERICAL VARIABLES: DESCRIPTIVE STATISTICS            \n")
  cat("====================================================================\n")
  num_vars <- c("age", "bmi", "children", "charges")
  num_stats_list <- lapply(num_vars, function(v) compute_numeric_stats(df[[v]], v))
  num_stats_df <- do.call(rbind, num_stats_list)
  rownames(num_stats_df) <- NULL
  print(num_stats_df)
  cat("\n")
  
  # ----------------------------------------------------------------------------
  # 2. Univariate Analysis: Categorical Variables Frequency Distributions
  # ----------------------------------------------------------------------------
  cat("====================================================================\n")
  cat("      2. CATEGORICAL VARIABLES: FREQUENCY DISTRIBUTIONS             \n")
  cat("====================================================================\n")
  cat("\n--- Sex Distribution ---\n")
  sex_tbl <- table(df$sex)
  sex_prop <- round(prop.table(sex_tbl) * 100, 2)
  print(data.frame(Count = as.vector(sex_tbl), Percentage = paste0(as.vector(sex_prop), "%"), row.names = names(sex_tbl)))
  
  cat("\n--- Smoker Status Distribution ---\n")
  smoker_tbl <- table(df$smoker)
  smoker_prop <- round(prop.table(smoker_tbl) * 100, 2)
  print(data.frame(Count = as.vector(smoker_tbl), Percentage = paste0(as.vector(smoker_prop), "%"), row.names = names(smoker_tbl)))
  
  cat("\n--- Geographic Region Distribution ---\n")
  region_tbl <- table(df$region)
  region_prop <- round(prop.table(region_tbl) * 100, 2)
  print(data.frame(Count = as.vector(region_tbl), Percentage = paste0(as.vector(region_prop), "%"), row.names = names(region_tbl)))
  
  cat("\n--- Children Count Distribution ---\n")
  child_tbl <- table(df$children)
  child_prop <- round(prop.table(child_tbl) * 100, 2)
  print(data.frame(Count = as.vector(child_tbl), Percentage = paste0(as.vector(child_prop), "%"), row.names = names(child_tbl)))
  cat("\n")
  
  # ----------------------------------------------------------------------------
  # 3. Bivariate Relationships with Insurance Charges (Using dplyr)
  # ----------------------------------------------------------------------------
  cat("====================================================================\n")
  cat("       3. BIVARIATE RELATIONSHIPS WITH INSURANCE CHARGES            \n")
  cat("====================================================================\n")
  
  # A. Smoking Status vs Charges
  cat("\n--- A. Smoking Status vs Charges ---\n")
  smoker_summary <- df %>%
    group_by(smoker) %>%
    summarise(
      Count = n(),
      Mean = round(mean(charges), 2),
      Median = round(median(charges), 2),
      SD = round(sd(charges), 2),
      IQR = round(IQR(charges), 2),
      .groups = "drop"
    )
  print(as.data.frame(smoker_summary))
  smoker_ratio <- mean(df$charges[df$smoker == "yes"]) / mean(df$charges[df$smoker == "no"])
  cat(sprintf("Insight: Smokers incur on average %.2fx higher insurance charges than non-smokers.\n", smoker_ratio))
  
  # B. Age vs Charges (Correlation & Age Groups)
  cat("\n--- B. Age vs Charges ---\n")
  age_cor <- cor(df$age, df$charges)
  cat(sprintf("Pearson Correlation Coefficient (Age vs Charges): r = %.4f (Moderate Positive)\n", age_cor))
  df$age_group <- cut(df$age, breaks = c(17, 29, 44, 54, 65), labels = c("18-29", "30-44", "45-54", "55-64"))
  age_summary <- df %>%
    group_by(age_group) %>%
    summarise(
      Count = n(),
      Mean = round(mean(charges), 2),
      Median = round(median(charges), 2),
      SD = round(sd(charges), 2),
      .groups = "drop"
    )
  print(as.data.frame(age_summary))
  
  # C. BMI vs Charges (Correlation & Clinical BMI Categories)
  cat("\n--- C. BMI vs Charges ---\n")
  bmi_cor <- cor(df$bmi, df$charges)
  cat(sprintf("Pearson Correlation Coefficient (BMI vs Charges): r = %.4f (Weak-to-Moderate Positive)\n", bmi_cor))
  df$bmi_cat <- cut(df$bmi, breaks = c(0, 18.5, 24.9, 29.9, Inf),
                    labels = c("Underweight (<18.5)", "Normal (18.5-24.9)", "Overweight (25-29.9)", "Obese (30+)"))
  bmi_summary <- df %>%
    group_by(bmi_cat) %>%
    summarise(
      Count = n(),
      Mean = round(mean(charges), 2),
      Median = round(median(charges), 2),
      SD = round(sd(charges), 2),
      .groups = "drop"
    )
  print(as.data.frame(bmi_summary))
  
  # D. Geographic Region vs Charges
  cat("\n--- D. Region vs Charges ---\n")
  reg_summary <- df %>%
    group_by(region) %>%
    summarise(
      Count = n(),
      Mean = round(mean(charges), 2),
      Median = round(median(charges), 2),
      SD = round(sd(charges), 2),
      .groups = "drop"
    )
  print(as.data.frame(reg_summary))
  
  # E. Number of Children vs Charges
  cat("\n--- E. Number of Children vs Charges ---\n")
  child_summary <- df %>%
    group_by(children) %>%
    summarise(
      Count = n(),
      Mean = round(mean(charges), 2),
      Median = round(median(charges), 2),
      SD = round(sd(charges), 2),
      .groups = "drop"
    )
  print(as.data.frame(child_summary))
  
  # ----------------------------------------------------------------------------
  # 4. Correlation and Covariance Analysis
  # ----------------------------------------------------------------------------
  cat("\n====================================================================\n")
  cat("          4. CORRELATION AND COVARIANCE ANALYSIS                    \n")
  cat("====================================================================\n")
  num_df <- df %>% select(age, bmi, children, charges)
  
  cat("\n--- Covariance Matrix ---\n")
  cov_mat <- round(cov(num_df), 2)
  print(cov_mat)
  
  cat("\n--- Pearson Correlation Matrix ---\n")
  cor_mat <- round(cor(num_df), 4)
  print(cor_mat)
  
  cat("\nExploratory Data Analysis completed successfully.\n")
  
  invisible(list(
    num_stats = num_stats_df,
    smoker_summary = smoker_summary,
    age_summary = age_summary,
    bmi_summary = bmi_summary,
    region_summary = reg_summary,
    child_summary = child_summary,
    covariance_matrix = cov_mat,
    correlation_matrix = cor_mat
  ))
}

# Run EDA
eda_results <- run_eda()
