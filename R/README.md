# R Analytics Pipeline Documentation

This folder contains the complete statistical analysis, data processing, and predictive modeling pipeline for the Medical Insurance Cost Analysis project.

## 1. Prerequisites & Required R Packages

Ensure R (version 4.0 or higher) is installed. The required packages can be installed by running the following command in an R session:

```r
required_packages <- c(
  "dplyr",      # Data manipulation and transformation
  "tidyr",      # Tidy data operations
  "ggplot2",    # Statistical visualizations
  "scales",     # Chart scale formatting (dollar, commas)
  "plotly",     # Interactive graphing
  "DT"          # Interactive HTML data tables
)

install.packages(required_packages, repos = "https://cloud.r-project.org")
```

## 2. Execution Order

The R scripts are structured sequentially to mirror the data analytics lifecycle. They should be executed from the project root directory in the following order:

```powershell
# Step 1: Import dataset and display structural summary
Rscript R/import_data.R

# Step 2: Quality audit, duplicate removal, factor conversion -> output/insurance_cleaned.csv
Rscript R/data_cleaning.R

# Step 3: Compute univariate summaries, bivariate metrics, covariance, and correlation
Rscript R/eda.R

# Step 4: Generate and export 8 publication-grade charts -> output/plots/*.png
Rscript R/visualization.R

# Step 5: Execute Welch's two-sample t-test and Kruskal-Wallis test
Rscript R/hypothesis_testing.R

# Step 6: Train multiple linear regression model -> output/insurance_model.rds
Rscript R/regression.R

# Step 7: Run sample test profile predictions and custom scoring function
Rscript R/prediction.R
```

## 3. Script Descriptions

- **`import_data.R`**: Loads `data/insurance.csv` and displays structure (`str`), head records, dimensions (`dim`), and data types.
- **`data_cleaning.R`**: Checks for missing values, identifies duplicate rows (removes Row 582), validates clinical ranges, converts categorical columns to factors, and saves `output/insurance_cleaned.csv`.
- **`eda.R`**: Computes parametric and non-parametric statistics, frequency distributions, and covariance/correlation matrices.
- **`visualization.R`**: Builds and exports 8 ggplot2 visualizations to `output/plots/`.
- **`hypothesis_testing.R`**: Evaluates smoker vs. non-smoker cost differences (Welch t-test) and regional cost differences (Kruskal-Wallis).
- **`regression.R`**: Fits multiple linear regression (`charges ~ age + sex + bmi + children + smoker + region`), reports $R^2$, RMSE, MAE, and saves `output/insurance_model.rds`.
- **`prediction.R`**: Provides a scoring function with 95% prediction intervals and evaluates 4 benchmark profiles.
