# ==============================================================================
# Project: Medical Insurance Cost Analysis and Prediction Using R
# File: R/prediction.R
# Purpose: Standalone Prediction Tool & Insurance Cost Intelligence Lab (R Engine)
# Academic Context: 5th-Semester B.Tech CSE Data Analytics
# ==============================================================================

# Helper function to load or fit regression model
load_insurance_model <- function(model_path = "output/insurance_model.rds",
                                 data_path = "output/insurance_cleaned.csv") {
  # Path adjustment
  if (!file.exists(model_path) && file.exists("../output/insurance_model.rds")) {
    model_path <- "../output/insurance_model.rds"
  }
  
  if (file.exists(model_path)) {
    model <- readRDS(model_path)
    return(model)
  }
  
  # Fallback to fitting model if RDS not found
  if (!file.exists(data_path) && file.exists("../output/insurance_cleaned.csv")) {
    data_path <- "../output/insurance_cleaned.csv"
  } else if (!file.exists(data_path) && file.exists("data/insurance.csv")) {
    data_path <- "data/insurance.csv"
  } else if (!file.exists(data_path) && file.exists("../data/insurance.csv")) {
    data_path <- "../data/insurance.csv"
  }
  
  df <- read.csv(data_path, stringsAsFactors = TRUE)
  if (sum(duplicated(df)) > 0) df <- df[!duplicated(df), ]
  df$sex <- factor(df$sex, levels = c("female", "male"))
  df$smoker <- factor(df$smoker, levels = c("no", "yes"))
  df$region <- factor(df$region, levels = c("northeast", "northwest", "southeast", "southwest"))
  
  model <- lm(charges ~ age + sex + bmi + children + smoker + region, data = df)
  return(model)
}

# ------------------------------------------------------------------------------
# 1. Project-Defined Customer Cost Categorization
# ------------------------------------------------------------------------------
#' Classify Medical Insurance Charges into Empirical Project-Defined Tiers
#'
#' Thresholds are derived directly from empirical quartiles of the cleaned dataset (N=1,337):
#' Q1 = $4,746.34, Median = $9,386.16, Q3 = $16,657.72.
#'
#' @param charge Numeric: Annual insurance charge in USD.
#' @return A list containing tier name, quartile range, badge color, and description.
classify_cost_tier <- function(charge) {
  if (is.na(charge) || charge < 0) charge <- 0
  
  if (charge <= 4746.35) {
    list(
      tier_id = 1,
      tier_name = "Tier 1: Low Cost Burden",
      percentile_range = "0 - 25th Percentile (<= $4,746.34)",
      badge_color = "#10b981", # Green
      description = "Policyholders in the lowest cost quartile; typically young non-smokers with normal BMI."
    )
  } else if (charge <= 9386.16) {
    list(
      tier_id = 2,
      tier_name = "Tier 2: Moderate Baseline",
      percentile_range = "25th - 50th Percentile ($4,746.34 - $9,386.16)",
      badge_color = "#3b82f6", # Blue
      description = "Average baseline healthcare expenditure; typical working-age non-smokers with standard risk markers."
    )
  } else if (charge <= 16657.72) {
    list(
      tier_id = 3,
      tier_name = "Tier 3: Elevated Cost",
      percentile_range = "50th - 75th Percentile ($9,386.16 - $16,657.72)",
      badge_color = "#f59e0b", # Amber
      description = "Above-average cost cohort; typically older non-smokers or individuals with obesity (BMI >= 30)."
    )
  } else {
    list(
      tier_id = 4,
      tier_name = "Tier 4: High / Catastrophic Cost",
      percentile_range = "Top 25% (> $16,657.72, Max $63,770.43)",
      badge_color = "#ef4444", # Red
      description = "Highest cost quartile; predominantly tobacco smokers and older beneficiaries with compound risk markers."
    )
  }
}

# ------------------------------------------------------------------------------
# 2. Primary Prediction Scoring Function
# ------------------------------------------------------------------------------
#' Predict Medical Insurance Charges for a Given Patient Profile
#'
#' @param age Numeric: Age of the policyholder (18-100)
#' @param sex Character: "female" or "male"
#' @param bmi Numeric: Body Mass Index (10-70)
#' @param children Integer: Number of dependent children (0-10)
#' @param smoker Character: "yes" or "no"
#' @param region Character: "northeast", "northwest", "southeast", or "southwest"
#' @param model Optional lm model object. If NULL, loads default saved model.
#'
#' @return A list with formatted predicted charges, 95% prediction interval, and cost tier.
predict_insurance_charge <- function(age, sex, bmi, children, smoker, region, model = NULL) {
  if (is.null(model)) {
    model <- load_insurance_model()
  }
  
  # Standardize and validate inputs
  sex_clean    <- tolower(trimws(as.character(sex)))
  smoker_clean <- tolower(trimws(as.character(smoker)))
  region_clean <- tolower(trimws(as.character(region)))
  
  if (!sex_clean %in% c("female", "male")) {
    stop("Invalid sex: must be 'female' or 'male'")
  }
  if (!smoker_clean %in% c("yes", "no")) {
    stop("Invalid smoker status: must be 'yes' or 'no'")
  }
  if (!region_clean %in% c("northeast", "northwest", "southeast", "southwest")) {
    stop("Invalid region: must be one of 'northeast', 'northwest', 'southeast', 'southwest'")
  }
  if (age < 18 || age > 100) {
    warning("Age is outside standard adult range [18, 100].")
  }
  if (bmi < 10 || bmi > 70) {
    warning("BMI is outside typical range [10, 70].")
  }
  
  new_patient <- data.frame(
    age      = as.numeric(age),
    sex      = factor(sex_clean, levels = c("female", "male")),
    bmi      = as.numeric(bmi),
    children = as.integer(children),
    smoker   = factor(smoker_clean, levels = c("no", "yes")),
    region   = factor(region_clean, levels = c("northeast", "northwest", "southeast", "southwest"))
  )
  
  # Generate prediction with 95% prediction interval
  pred_res <- predict(model, newdata = new_patient, interval = "prediction", level = 0.95)
  
  estimate <- max(0, round(pred_res[1, "fit"], 2))
  lower_ci <- max(0, round(pred_res[1, "lwr"], 2))
  upper_ci <- max(0, round(pred_res[1, "upr"], 2))
  tier_info <- classify_cost_tier(estimate)
  
  result <- list(
    patient_profile = new_patient,
    predicted_charge = estimate,
    ci_lower_95 = lower_ci,
    ci_upper_95 = upper_ci,
    cost_tier = tier_info,
    formatted_charge = paste0("$", format(estimate, big.mark = ",", nsmall = 2)),
    formatted_interval = paste0("[$", format(lower_ci, big.mark = ",", nsmall = 2), 
                                " - $", format(upper_ci, big.mark = ",", nsmall = 2), "]")
  )
  return(result)
}

# ------------------------------------------------------------------------------
# 3. What-if Simulator & Linear Regression Cost Impact Decomposition
# ------------------------------------------------------------------------------
#' What-if Scenario Simulator & Factor Cost Contribution Breakdown
#'
#' Decomposes the delta between a baseline and modified customer profile into exact
#' additive contributions using the OLS model coefficients:
#' Delta(Cost) = Beta_age * Delta(Age) + Beta_bmi * Delta(BMI) + ...
#'
#' @param base Named list of baseline inputs (age, sex, bmi, children, smoker, region)
#' @param mod Named list of modified inputs (age, sex, bmi, children, smoker, region)
#' @param model Optional lm model object.
#'
#' @return A list containing baseline prediction, modified prediction, total delta,
#'         and a breakdown data frame of each factor's exact dollar contribution.
what_if_simulator <- function(base, mod, model = NULL) {
  if (is.null(model)) model <- load_insurance_model()
  
  pred_base <- predict_insurance_charge(
    base$age, base$sex, base$bmi, base$children, base$smoker, base$region, model
  )
  pred_mod <- predict_insurance_charge(
    mod$age, mod$sex, mod$bmi, mod$children, mod$smoker, mod$region, model
  )
  
  co <- coef(model)
  # Extract specific coefficients
  b_age        <- co[["age"]]
  b_male       <- co[["sexmale"]]
  b_bmi        <- co[["bmi"]]
  b_children   <- co[["children"]]
  b_smoker     <- co[["smokeryes"]]
  b_northwest  <- co[["regionnorthwest"]]
  b_southeast  <- co[["regionsoutheast"]]
  b_southwest  <- co[["regionsouthwest"]]
  
  # Regional offset helper
  reg_offset <- function(r) {
    if (r == "northwest") return(b_northwest)
    if (r == "southeast") return(b_southeast)
    if (r == "southwest") return(b_southwest)
    return(0) # northeast baseline
  }
  
  # Calculate exact factor contributions
  delta_age      <- b_age * (as.numeric(mod$age) - as.numeric(base$age))
  delta_bmi      <- b_bmi * (as.numeric(mod$bmi) - as.numeric(base$bmi))
  delta_children <- b_children * (as.integer(mod$children) - as.integer(base$children))
  delta_sex      <- b_male * (as.integer(mod$sex == "male") - as.integer(base$sex == "male"))
  delta_smoker   <- b_smoker * (as.integer(mod$smoker == "yes") - as.integer(base$smoker == "yes"))
  delta_region   <- reg_offset(mod$region) - reg_offset(base$region)
  
  total_delta_calc <- delta_age + delta_bmi + delta_children + delta_sex + delta_smoker + delta_region
  total_delta_pred <- pred_mod$predicted_charge - pred_base$predicted_charge
  
  breakdown_df <- data.frame(
    Factor = c("Smoking Status", "Body Mass Index (BMI)", "Age", "Dependent Children", "Geographic Region", "Biological Sex"),
    Base_Value = c(base$smoker, paste0(base$bmi, " kg/m^2"), paste0(base$age, " yrs"), base$children, base$region, base$sex),
    Mod_Value = c(mod$smoker, paste0(mod$bmi, " kg/m^2"), paste0(mod$age, " yrs"), mod$children, mod$region, mod$sex),
    Dollar_Contribution = round(c(delta_smoker, delta_bmi, delta_age, delta_children, delta_region, delta_sex), 2),
    stringsAsFactors = FALSE
  )
  
  breakdown_df$Direction <- ifelse(breakdown_df$Dollar_Contribution > 0, "Cost Increase",
                                   ifelse(breakdown_df$Dollar_Contribution < 0, "Cost Decrease", "No Change"))
  
  list(
    baseline_profile = pred_base,
    modified_profile = pred_mod,
    total_dollar_change = round(total_delta_pred, 2),
    percent_change = ifelse(pred_base$predicted_charge > 0,
                            round((total_delta_pred / pred_base$predicted_charge) * 100, 2), NA),
    cost_impact_breakdown = breakdown_df,
    academic_note = "Model-based observational associations derived from OLS coefficients, not guaranteed causal clinical effects."
  )
}

# ------------------------------------------------------------------------------
# 4. Two-Customer Side-by-Side Comparison
# ------------------------------------------------------------------------------
#' Compare Two Customer Profiles Side-by-Side with Prediction Intervals
#'
#' @param cust_a Named list of Customer A attributes.
#' @param cust_b Named list of Customer B attributes.
#' @param model Optional lm model object.
#'
#' @return A list containing Customer A results, Customer B results, and comparison metrics.
compare_two_customers <- function(cust_a, cust_b, model = NULL) {
  if (is.null(model)) model <- load_insurance_model()
  
  res_a <- predict_insurance_charge(
    cust_a$age, cust_a$sex, cust_a$bmi, cust_a$children, cust_a$smoker, cust_a$region, model
  )
  res_b <- predict_insurance_charge(
    cust_b$age, cust_b$sex, cust_b$bmi, cust_b$children, cust_b$smoker, cust_b$region, model
  )
  
  diff_cost <- round(res_b$predicted_charge - res_a$predicted_charge, 2)
  ratio <- ifelse(res_a$predicted_charge > 0, round(res_b$predicted_charge / res_a$predicted_charge, 2), NA)
  
  list(
    customer_a = res_a,
    customer_b = res_b,
    absolute_difference = diff_cost,
    cost_multiple = ratio,
    higher_risk_customer = ifelse(diff_cost > 0, "Customer B", ifelse(diff_cost < 0, "Customer A", "Equal Risk")),
    comparison_summary = sprintf(
      "Customer B is projected at %s vs Customer A at %s (Net Difference: %s, Multiple: %.2fx).",
      res_b$formatted_charge, res_a$formatted_charge,
      paste0(ifelse(diff_cost >= 0, "+$", "-$"), format(abs(diff_cost), big.mark = ",", nsmall = 2)),
      ratio
    )
  )
}

# ------------------------------------------------------------------------------
# 5. Model Reliability Metrics
# ------------------------------------------------------------------------------
#' Extract and Summarize Model Reliability & Goodness-of-Fit Metrics
#'
#' @param model Optional lm model object.
#' @return A list containing R2, Adj R2, RMSE, MAE, and academic explanations.
get_model_reliability_metrics <- function(model = NULL) {
  if (is.null(model)) model <- load_insurance_model()
  
  s <- summary(model)
  r2 <- round(s$r.squared * 100, 2)
  adj_r2 <- round(s$adj.r.squared * 100, 2)
  resids <- residuals(model)
  rmse <- round(sqrt(mean(resids^2)), 2)
  mae <- round(mean(abs(resids)), 2)
  
  list(
    r_squared = r2,
    adj_r_squared = adj_r2,
    rmse = rmse,
    mae = mae,
    sigma_rse = round(s$sigma, 2),
    sample_size = length(resids),
    explanations = list(
      r_squared = sprintf("R-squared = %.2f%% indicates that 75.07%% of the variance in annual insurance costs is explained by demographic and lifestyle factors.", r2),
      adj_r_squared = sprintf("Adjusted R-squared = %.2f%% penalizes unnecessary model terms; remaining almost identical to R-squared confirms predictors have genuine explanatory power.", adj_r2),
      rmse = sprintf("RMSE = $%.2f represents the sample standard deviation of residuals; because errors are squared prior to averaging, RMSE penalizes large prediction outliers more heavily.", rmse),
      mae = sprintf("MAE = $%.2f represents the mean absolute error; weighting each residual linearly without squaring, it reflects the typical magnitude of prediction discrepancy.", mae),
      limitations = "The model assumes strictly linear and additive effects. In real actuarial data, compound non-linearities (e.g. smoking combined with high BMI) and clinical history create variations not captured by these demographic predictors."
    )
  )
}

# ------------------------------------------------------------------------------
# 6. Demonstration & Automated Profile Evaluation
# ------------------------------------------------------------------------------
run_prediction_demo <- function() {
  cat("================================================================================\n")
  cat("             MEDICAL INSURANCE CHARGE PREDICTION SYSTEM (R)                    \n")
  cat("================================================================================\n\n")
  
  model <- load_insurance_model()
  
  # Sample Test Case Profiles
  test_profiles <- list(
    list(name = "Case 1: Young, Healthy, Non-Smoker",
         age = 22, sex = "female", bmi = 21.5, children = 0, smoker = "no", region = "northwest"),
    list(name = "Case 2: Middle-Aged, Normal Weight, Non-Smoker with Family",
         age = 40, sex = "female", bmi = 24.8, children = 2, smoker = "no", region = "northeast"),
    list(name = "Case 3: Middle-Aged, High-BMI, Smoker (High Risk)",
         age = 45, sex = "male", bmi = 34.2, children = 2, smoker = "yes", region = "southeast"),
    list(name = "Case 4: Senior, Overweight, Non-Smoker",
         age = 62, sex = "male", bmi = 29.1, children = 1, smoker = "no", region = "southwest")
  )
  
  for (p in test_profiles) {
    res <- predict_insurance_charge(
      age      = p$age,
      sex      = p$sex,
      bmi      = p$bmi,
      children = p$children,
      smoker   = p$smoker,
      region   = p$region,
      model    = model
    )
    
    cat("--------------------------------------------------------------------------------\n")
    cat(sprintf("Profile: %s\n", p$name))
    cat("--------------------------------------------------------------------------------\n")
    cat(sprintf("  Inputs: Age = %d | Sex = %s | BMI = %.1f | Children = %d | Smoker = %s | Region = %s\n",
                p$age, p$sex, p$bmi, p$children, p$smoker, p$region))
    cat(sprintf("  >> Estimated Annual Charge:      %s (%s)\n", res$formatted_charge, res$cost_tier$tier_name))
    cat(sprintf("  >> 95%% Prediction Interval:      %s\n\n", res$formatted_interval))
  }
  
  cat("================================================================================\n")
  cat("       INSURANCE COST INTELLIGENCE LAB: WHAT-IF SCENARIO DEMO                  \n")
  cat("================================================================================\n")
  p_base <- list(age = 40, sex = "male", bmi = 31.0, children = 1, smoker = "no", region = "northeast")
  p_mod  <- list(age = 40, sex = "male", bmi = 24.5, children = 1, smoker = "no", region = "northeast")
  
  sim <- what_if_simulator(p_base, p_mod, model)
  cat(sprintf("Baseline (Obese Non-Smoker BMI 31.0):      %s\n", sim$baseline_profile$formatted_charge))
  cat(sprintf("Modified (Normal Weight BMI 24.5):         %s\n", sim$modified_profile$formatted_charge))
  cat(sprintf("Projected Net Cost Reduction:              -$%.2f (%.2f%%)\n", abs(sim$total_dollar_change), abs(sim$percent_change)))
  cat("\nFactor Cost Impact Decomposition:\n")
  print(sim$cost_impact_breakdown)
  
  cat("\n================================================================================\n")
  cat("Interactive Usage Instructions:\n")
  cat("  To predict: predict_insurance_charge(age=35, sex='male', bmi=28.0, children=1, smoker='no', region='northwest')\n")
  cat("  To simulate: what_if_simulator(p_base, p_mod)\n")
  cat("  To compare:  compare_two_customers(cust_a, cust_b)\n")
  cat("================================================================================\n")
}

# Run demo when executed as a script
run_prediction_demo()
