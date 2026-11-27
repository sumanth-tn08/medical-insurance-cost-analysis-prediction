# Medical Insurance Cost Analysis & Prediction Using R

An end-to-end econometric and data analytics study developed for the **B.Tech Computer Science and Engineering (CSE)** Data Analytics curriculum.

This project delivers an empirical analysis investigating the demographic, physiological, and behavioral risk factors driving annual healthcare expenditures. The implementation utilizes **R** for statistical computation, econometric modeling, and data preprocessing, coupled with a responsive, publication-quality **Quarto Dashboard** featuring the **Insurance Cost Intelligence Lab**.

---

## Dashboard Preview & Screenshots

### 1. Dashboard Overview
![Dashboard Overview](screenshots/overview.png)
*Executive summary cards, demographic distributions, and high-level health risk factors.*

### 2. Exploratory Data Visualizations
![Data Visualizations](screenshots/visualizations.png)
*Interactive scatter plots, density plots, and correlation matrices analyzing cost drivers.*

### 3. Statistical Hypothesis Testing
![Hypothesis Testing](screenshots/hypothesis-testing.png)
*Two-sample Welch t-test (smokers vs. non-smokers) and Kruskal-Wallis test across US geographic regions.*

### 4. Econometric Regression Analysis
![Regression Analysis](screenshots/regression.png)
*Ordinary Least Squares (OLS) model estimation, residual diagnostics, and goodness-of-fit metrics.*

### 5. Insurance Cost Intelligence Lab
![Insurance Cost Intelligence Lab](screenshots/intelligence-lab.png)
*Interactive What-If simulator, exact OLS factor contribution breakdown, and two-customer comparison with 95% prediction intervals.*

---

## 1. Project Overview & Objectives

Healthcare expenditures exhibit substantial variance across individuals due to lifestyle habits, biological risk factors, and geographic distribution. Using an actuarial policyholder dataset, this project implements a complete data analytics and econometric pipeline:

1. **Data Ingestion & Integrity Auditing:** Systematic audit of schema, data types, and completeness.
2. **Data Cleaning & Deduplication:** Detection and elimination of duplicate records, factor encoding, and validated CSV export.
3. **Exploratory Data Analysis (EDA):** Univariate and bivariate parametric/non-parametric summaries using `dplyr` and `tidyr`.
4. **Covariance & Correlation Analysis:** Quantifying unscaled linear association (covariance) and standardized Pearson correlation.
5. **Data Visualization:** High-resolution `ggplot2` figures and interactive `plotly` dashboard widgets.
6. **Statistical Hypothesis Testing:** Rigorous two-sample Welch t-test and non-parametric Kruskal-Wallis test at $\alpha = 0.05$.
7. **Multiple Linear Regression (OLS):** Parameter estimation, p-value significance testing, and goodness-of-fit evaluation ($R^2 = 75.07\%$).
8. **Insurance Cost Intelligence Lab:** Interactive What-if scenario analysis, mathematical factor impact decomposition ($\sum \beta_i \Delta X_i \equiv \Delta \hat{Y}$), two-customer comparative evaluation, and empirical cost tier benchmarking.

---

## 2. Dataset Information

- **Source File:** `data/insurance.csv`
- **Raw Observations:** 1,338 records, 7 variables
- **Cleaned Observations:** 1,337 records (1 duplicate record removed), 7 variables
- **Source:** Publicly available medical insurance cost dataset derived from US demographic and actuarial records.

### Variable Dictionary

| Attribute | Data Type | Description | Range / Levels | Summary Metric |
|:---|:---|:---|:---|:---|
| `age` | Integer | Age of primary beneficiary | 18 – 64 years | Mean: 39.22 years |
| `sex` | Factor | Biological sex of beneficiary | `female`, `male` | 49.51% Female, 50.49% Male |
| `bmi` | Numeric | Body Mass Index ($\text{kg/m}^2$) | 15.96 – 53.13 $\text{kg/m}^2$ | Mean: 30.66, Median: 30.40 |
| `children` | Integer | Dependent children covered | 0 – 5 dependents | 42.9% have 0 children |
| `smoker` | Factor | Tobacco smoking status | `no`, `yes` | 79.51% Non-Smokers, 20.49% Smokers |
| `region` | Factor | US geographic residential region | `northeast`, `northwest`, `southeast`, `southwest` | Balanced across 4 regions |
| `charges` | Numeric | Annual medical costs billed (USD) | \$1,121.87 – \$63,770.43 | Mean: \$13,279.12, Median: \$9,386.16 |

### Data Quality & Preprocessing Audit
- **Missing Value Audit:** Audited across all 7 columns using `colSums(is.na(data))`. Confirmed **0 missing values (100% completeness)**.
- **Duplicate Detection:** Identified exactly 1 duplicate record: **Row 582** (identical to **Row 196** across all 7 fields: age 19, male, BMI 30.59, 0 children, non-smoker, northwest, charges \$1,639.56). Removed 1 row, leaving 1,337 clean observations saved to `output/insurance_cleaned.csv`.
- **Integrity Validation:** Validated that age $\ge 0$, BMI $\ge 10$, and charges $> 0$.

---

## 3. Technology Stack

- **Language:** R (version 4.6.2)
- **Data Wrangling:** `dplyr`, `tidyr`, Base R
- **Visualizations:** `ggplot2`, `plotly`, `scales`
- **Data Tables:** `DT` (DataTables for R)
- **Reporting & Interactive Dashboard:** Quarto (`format: dashboard`, theme `cosmo`)
- **Strictly Avoided:** Shiny, Python backends, Node.js, Flask, heavy server architectures.

---

## 4. Key Analytical & Statistical Findings

### A. Covariance & Correlation Analysis
- **Covariance:**
  - $\text{Cov}(\text{Age}, \text{Charges}) = 50,736.83$
  - $\text{Cov}(\text{BMI}, \text{Charges}) = 14,657.63$
  - $\text{Cov}(\text{Children}, \text{Charges}) = 983.88$
- **Pearson Correlation ($r$):**
  - Smoking status exhibits the strongest correlation with charges ($r \approx 0.79$).
  - Age ($r = 0.2983$) and BMI ($r = 0.1984$) exhibit statistically significant moderate positive linear relationships.
  - Number of children ($r = 0.0674$) exhibits a weak positive relationship.

### B. Statistical Hypothesis Testing ($\alpha = 0.05$)

#### 1. Independent Two-Sample Welch t-Test (Smoker vs. Non-Smoker)
- **Hypotheses:** $H_0: \mu_{\text{smoker}} = \mu_{\text{non-smoker}}$ vs. $H_1: \mu_{\text{smoker}} \neq \mu_{\text{non-smoker}}$
- **Test Statistic:** $t = -32.742, df = 311.88, p = 6.262 \times 10^{-103} < 2.2 \times 10^{-16}$
- **95% Confidence Interval for Difference:** $[-\$25,028.35, -\$22,190.79]$
- **Conclusion:** **Reject $H_0$**. Smokers incur an average annual medical cost of **\$32,050.23** compared to **\$8,440.66** for non-smokers—a statistically significant surcharge of **+\$23,609.57** (3.80× premium).

#### 2. Kruskal-Wallis Rank-Sum Test (Across 4 Geographic Regions)
- **Hypotheses:** $H_0: \theta_{\text{NE}} = \theta_{\text{NW}} = \theta_{\text{SE}} = \theta_{\text{SW}}$ vs. $H_1:$ At least one region median differs
- **Test Statistic:** $\chi^2 = 4.6225, df = 3, p = 0.2016$
- **Conclusion:** **Fail to Reject $H_0$**. Because $p = 0.2016 > 0.05$, there is no statistically significant difference in median healthcare expenditures across the four US geographic regions.

---

## 5. Multiple Linear Regression Model

### Model Specification

$$\begin{aligned}
\widehat{\text{Charges}} &= -11,936.56 + 256.76 \times \text{age} - 129.48 \times (\text{sex} == \text{male}) \\
&+ 339.25 \times \text{bmi} + 474.82 \times \text{children} + 23,847.33 \times (\text{smoker} == \text{yes}) \\
&- 349.23 \times (\text{region} == \text{northwest}) - 1,035.27 \times (\text{region} == \text{southeast}) \\
&- 960.08 \times (\text{region} == \text{southwest})
\end{aligned}$$

### Model Performance Metrics

| Metric | Value | Interpretation |
|:---|:---|:---|
| **$R^2$ (Coefficient of Determination)** | **75.07%** | Explains 75.07% of the total variance in medical charges. |
| **Adjusted $R^2$** | **74.92%** | Penalizes parameter count; confirms strong explanatory power. |
| **Residual Standard Error (RSE)** | **\$6,062** | Degree of residual dispersion on 1,328 degrees of freedom. |
| **Root Mean Squared Error (RMSE)** | **\$6,043.85** | Typical prediction error magnitude across the dataset. |
| **Mean Absolute Error (MAE)** | **\$4,173.49** | Average absolute deviation between actual and predicted charges. |
| **F-Statistic** | **$F(8, 1328) = 500, p < 2.2 \times 10^{-16}$** | Overall model regression is highly statistically significant. |

### Coefficient Significance

- **Smoking Status (`smoker:yes`):** $+\$23,847.33$ ($p < 2 \times 10^{-16}$) — Dominant primary cost driver.
- **Body Mass Index (`bmi`):** $+\$339.25$ per $\text{kg/m}^2$ ($p < 2 \times 10^{-16}$).
- **Age (`age`):** $+\$256.76$ per additional year of age ($p < 2 \times 10^{-16}$).
- **Dependents (`children`):** $+\$474.82$ per covered child ($p = 0.0006$).
- **Biological Sex (`sex:male`):** $-\$129.48$ ($p = 0.698$) — Statistically insignificant.

---

## 6. Insurance Cost Intelligence Lab

The dashboard includes a dedicated decision-support suite:

### 1. What-If Scenario Simulator
- Adjust individual demographic sliders (age, BMI, children) and categorical selectors (smoking status, sex, region).
- Instantaneously computes the expected annual charge using the trained OLS regression model.

### 2. Exact OLS Factor Contribution Breakdown
- Decomposes the delta between baseline and modified customer profiles mathematically:
  $$\Delta \widehat{Y} = \sum_{j} \beta_j (X_{j,\text{modified}} - X_{j,\text{baseline}})$$
- Renders an intuitive horizontal contribution chart showing exactly which lifestyle or demographic change contributed positively or negatively to the premium difference.
- Distinguishes model-based statistical associations from causal clinical effects.

### 3. Two-Customer Comparative Assessment
- Evaluates two arbitrary customer profiles side-by-side.
- Computes exact **95% Prediction Intervals** matching `predict.lm(interval = "prediction")` using the full parameter variance-covariance matrix:
  $$\text{SE}_{\text{pred}} = \sqrt{\hat{\sigma}^2 + \mathbf{x}_0^T \mathbf{V}_{\hat{\beta}} \mathbf{x}_0}, \quad \text{PI}_{95\%} = \hat{y}_0 \pm t_{0.975, 1328} \times \text{SE}_{\text{pred}}$$

### 4. Empirical Cost Tiers
Categorizes risk profiles based on the empirical quartiles of the cleaned dataset:
- **Low Cost Tier:** $<\$4,746.34$ ($< Q_1$)
- **Moderate Cost Tier:** $\$4,746.34 - \$9,386.16$ ($Q_1$ to Median)
- **High Cost Tier:** $\$9,386.16 - \$16,657.72$ (Median to $Q_3$)
- **Very High Cost Tier:** $>\$16,657.72$ ($> Q_3$)

---

## 7. Project Directory Structure

```text
DAprojects/
├── _quarto.yml                     # Quarto project rendering configuration
├── LICENSE                         # MIT License (2026)
├── README.md                       # Master project documentation
├── data/
│   └── insurance.csv               # Raw source dataset (1,338 records)
├── output/
│   ├── insurance_cleaned.csv       # Cleaned, deduplicated dataset (1,337 records)
│   ├── insurance_model.rds         # Serialized Multiple Linear Regression model
│   └── plots/                      # High-resolution ggplot2 visualization exports
│       ├── fig1_age_distribution.png
│       ├── fig2_charges_distribution.png
│       ├── fig3_bmi_distribution.png
│       ├── fig4_charges_by_smoker.png
│       ├── fig5_charges_by_region.png
│       ├── fig6_age_vs_charges.png
│       ├── fig7_bmi_vs_charges.png
│       ├── fig8_correlation_heatmap.png
│       └── fig9_actual_vs_predicted.png
├── R/
│   ├── README.md                   # R script documentation & package install guide
│   ├── import_data.R               # Step 1: Data ingestion and schema validation
│   ├── data_cleaning.R             # Step 2: Quality audit, deduplication, factor conversion
│   ├── eda.R                       # Step 3: Descriptive statistics, covariance, correlation
│   ├── visualization.R             # Step 4: Publication-quality ggplot2 figure generation
│   ├── hypothesis_testing.R        # Step 5: Welch t-test & Kruskal-Wallis test
│   ├── regression.R                # Step 6: OLS multiple linear regression model
│   └── prediction.R                # Step 7: Prediction scoring functions & Intelligence Lab
├── dashboard/
│   ├── index.qmd                   # Master multi-tab Quarto dashboard source
│   ├── index.html                  # Compiled standalone HTML dashboard
│   ├── overview.qmd                # Sub-module report: Project Overview
│   ├── eda.qmd                     # Sub-module report: Exploratory Analysis
│   ├── statistics.qmd              # Sub-module report: Hypothesis Testing
│   ├── regression.qmd              # Sub-module report: Regression Analysis
│   └── prediction.qmd              # Sub-module report: Cost Prediction
└── screenshots/                    # Genuine dashboard captures
    ├── overview.png                # Dashboard overview tab
    ├── visualizations.png          # Visualizations tab
    ├── hypothesis-testing.png      # Hypothesis testing tab
    ├── regression.png              # Regression analysis tab
    └── intelligence-lab.png        # Cost Intelligence Lab tab
```

---

## 8. Execution Instructions

### A. Environment Setup

Install the required R packages by executing:

```r
install.packages(c("dplyr", "tidyr", "ggplot2", "scales", "plotly", "DT"))
```

### B. Executing Individual R Scripts

Run the pipeline sequentially from the project root directory:

```powershell
# 1. Data Import & Schema Validation
Rscript R/import_data.R

# 2. Data Cleaning & Deduplication (outputs insurance_cleaned.csv)
Rscript R/data_cleaning.R

# 3. Exploratory Data Analysis & Correlations
Rscript R/eda.R

# 4. Generate & Save Figures to output/plots/
Rscript R/visualization.R

# 5. Statistical Hypothesis Testing
Rscript R/hypothesis_testing.R

# 6. Fit & Serialize OLS Regression Model (outputs insurance_model.rds)
Rscript R/regression.R

# 7. Prediction Engine & Intelligence Lab Benchmarks
Rscript R/prediction.R
```

### C. Rendering the Quarto Dashboard

To compile the full interactive dashboard:

```powershell
quarto render dashboard/index.qmd
```

To launch the compiled HTML dashboard in your default browser:

```powershell
Start-Process "dashboard\index.html"
```

---

## 9. Limitations & Educational Disclaimer

1. **Academic Purpose:** Developed solely for educational purposes as part of the B.Tech Computer Science & Engineering Data Analytics curriculum.
2. **Simplified Actuarial Factors:** Real-world health insurance underwriting incorporates family medical histories, pre-existing chronic conditions, prescription drug tiers, and specific ICD-10 diagnostic codes.
3. **Linearity vs. Non-linear Interaction:** While OLS achieves $R^2 = 75.07\%$, the compound interaction between high BMI ($\ge 30$) and tobacco smoking exhibits non-linear exponential dynamics.
4. **Disclaimer:** This software is not intended for commercial healthcare billing, clinical decision-making, or actuarial underwriting.

---

## 10. License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
