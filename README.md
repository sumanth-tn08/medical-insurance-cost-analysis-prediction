# 🏥 Medical Insurance Cost Analysis & Prediction Using R

An end-to-end data analytics and econometric modeling project that investigates the demographic, physiological, and lifestyle factors driving personal healthcare expenditures. Built with **R** and styled with an interactive **Quarto Dashboard**, the project features the **Insurance Cost Intelligence Lab** for real-time scenario simulation and risk assessment.

---

## 📸 Dashboard Preview

### 1. Dashboard Overview
![Dashboard Overview](screenshots/overview.png)
*Executive summary with key metric cards, demographic distributions, and initial cost distributions.*

### 2. Exploratory Data Visualizations
![Exploratory Data Visualizations](screenshots/visualizations.png)
*Interactive scatter plots and distributions exploring correlations between age, BMI, smoking status, and annual charges.*

### 3. Statistical Hypothesis Testing
![Statistical Hypothesis Testing](screenshots/hypothesis-testing.png)
*Two-sample Welch t-test (smokers vs. non-smokers) and non-parametric Kruskal-Wallis test across US geographic regions.*

### 4. Regression Analysis
![Regression Analysis](screenshots/regression.png)
*Ordinary Least Squares (OLS) model coefficients, goodness-of-fit metrics, and actual vs. predicted diagnostics.*

### 5. Insurance Cost Intelligence Lab
![Insurance Cost Intelligence Lab](screenshots/intelligence-lab.png)
*Interactive What-If simulator, exact factor cost breakdown, and two-customer comparison with 95% prediction intervals.*

---

## ✨ Project Highlights

- **Complete Data Audit:** Audited all 1,338 records, verified 0 missing values, and removed 1 exact duplicate record (row 582).
- **Hypothesis-Driven Analysis:** Formally confirmed tobacco smoking as the dominant cost driver ($p < 2.2 \times 10^{-16}$) and proved US geographic regions show no statistically significant cost variation ($p = 0.2016$).
- **High-Accuracy Econometric Model:** Multiple Linear Regression explaining **75.07% of cost variance** ($R^2 = 0.7507$, Adjusted $R^2 = 0.7492$, $\text{RMSE} = \$6,043.85$).
- **Insurance Cost Intelligence Lab:** Interactive client-side What-If scenario simulation, exact OLS factor decomposition, and dual-profile risk comparison.
- **Pure R & Quarto Stack:** Zero external backend servers (no Python, Node.js, or Shiny dependencies required).

---

## 🔬 Insurance Cost Intelligence Lab

The dashboard includes a dedicated decision-support module designed to evaluate how individual risk factors translate into premium adjustments:

1. **What-If Scenario Simulator:**
   - Modify age, BMI, smoking status, covered dependents, sex, and geographic region.
   - Instantaneously recalculates estimated insurance charges using the trained regression model directly in the browser.
2. **Cost Impact Breakdown:**
   - Mathematically decomposes the total predicted cost delta into individual factor contributions:
     $$\Delta \widehat{\text{Charges}} = \sum_{j} \beta_j \times (X_{j,\text{modified}} - X_{j,\text{baseline}})$$
   - Displays contributions in an intuitive horizontal bar chart indicating cost increases or cost savings.
   - Explicitly distinguishes statistical model associations from clinical causality.
3. **Two-Customer Comparative Assessment:**
   - Input two customer profiles side-by-side to compare risk differentials.
   - Calculates exact **95% Prediction Intervals** matching `predict.lm(interval = "prediction")` using the full parameter covariance matrix.
4. **Empirical Risk Tiers:**
   - Benchmarks predictions against empirical dataset quartiles:
     - 🟢 **Tier 1 (Low Cost):** $<\$4,746.34$ ($< Q_1$)
     - 🟡 **Tier 2 (Moderate Baseline):** $\$4,746.34 - \$9,386.16$ ($Q_1$ to Median)
     - 🟠 **Tier 3 (Elevated Cost):** $\$9,386.16 - \$16,657.72$ (Median to $Q_3$)
     - 🔴 **Tier 4 (High / Catastrophic):** $>\$16,657.72$ ($> Q_3$)

---

## 🛠️ Technology Stack

| Component | Technology | Purpose |
|:---|:---|:---|
| **Programming Language** | **R (v4.6.2)** | Statistical computing, econometric modeling, and data pipelines |
| **Data Manipulation** | `dplyr`, `tidyr`, Base R | Filtering, deduplication, summaries, and factor encoding |
| **Data Visualization** | `ggplot2`, `plotly`, `scales` | Publication-ready static plots and interactive HTML charts |
| **Interactive Tables** | `DT` | Searchable, paginated dataset explorer |
| **Dashboard Architecture** | **Quarto** (`format: dashboard`) | Responsive, zero-server analytical dashboard reporting |

---

## 📊 Dataset Information

- **Source File:** [`data/insurance.csv`](data/insurance.csv)
- **Observations:** 1,338 raw records | 1,337 clean records (1 duplicate removed)
- **Completeness:** 100% complete across all 7 fields (0 missing values)

### Variable Dictionary

| Variable | Type | Description | Range / Levels | Sample Statistic |
|:---|:---|:---|:---|:---|
| `age` | Integer | Age of primary beneficiary | 18 – 64 years | Mean: 39.22 years |
| `sex` | Categorical | Biological sex | `female`, `male` | 49.5% Female, 50.5% Male |
| `bmi` | Numeric | Body Mass Index ($\text{kg/m}^2$) | 15.96 – 53.13 $\text{kg/m}^2$ | Mean: 30.66, Median: 30.40 |
| `children` | Integer | Dependent children covered | 0 – 5 children | 42.9% have 0 children |
| `smoker` | Categorical | Tobacco smoking habit | `no`, `yes` | 79.5% Non-smokers, 20.5% Smokers |
| `region` | Categorical | US residential region | `northeast`, `northwest`, `southeast`, `southwest` | ~25% per geographic zone |
| `charges` | Numeric | Annual medical costs billed (USD) | \$1,121.87 – \$63,770.43 | Mean: \$13,279.12, Median: \$9,386.16 |

---

## 🔄 Data Analysis Workflow

The project follows a modular 7-step analytical pipeline:

```text
[data/insurance.csv]
        │
        ▼
1. Import & Inspection (R/import_data.R)
        │
        ▼
2. Cleaning & Deduplication (R/data_cleaning.R) ───► [output/insurance_cleaned.csv]
        │
        ▼
3. Exploratory Data Analysis (R/eda.R)
        │
        ▼
4. Data Visualization (R/visualization.R) ────────► [output/plots/*.png]
        │
        ▼
5. Hypothesis Testing (R/hypothesis_testing.R)
        │
        ▼
6. Multiple Linear Regression (R/regression.R) ────► [output/insurance_model.rds]
        │
        ▼
7. Prediction & Intelligence Lab (R/prediction.R)
        │
        ▼
[dashboard/index.qmd] ────────────────────────────► [dashboard/index.html]
```

1. **[R/import_data.R](R/import_data.R):** Loads the dataset, inspects schema types, and verifies baseline dimensions.
2. **[R/data_cleaning.R](R/data_cleaning.R):** Checks for missing values, removes duplicate row 582, verifies clinical bounds, converts categories to factors, and exports the clean dataset.
3. **[R/eda.R](R/eda.R):** Computes descriptive statistics, group summaries, covariance, and Pearson correlation matrices.
4. **[R/visualization.R](R/visualization.R):** Generates 8 publication-grade `ggplot2` figures saved to `output/plots/`.
5. **[R/hypothesis_testing.R](R/hypothesis_testing.R):** Executes formal Welch t-test and Kruskal-Wallis non-parametric test at $\alpha = 0.05$.
6. **[R/regression.R](R/regression.R):** Estimates the OLS multiple linear regression model, evaluates residuals, and saves the trained model to `output/insurance_model.rds`.
7. **[R/prediction.R](R/prediction.R):** Implements point prediction, exact 95% prediction intervals, factor cost contribution decomposition, and benchmark test profiles.

---

## 📈 Important Statistical Findings

### 1. Two-Sample Welch t-Test: Smoking Impact
- **Hypotheses:** $H_0: \mu_{\text{smoker}} = \mu_{\text{non-smoker}}$ vs. $H_1: \mu_{\text{smoker}} \neq \mu_{\text{non-smoker}}$
- **Test Results:** $t = -32.742, df = 311.88, p < 2.2 \times 10^{-16}$
- **95% Confidence Interval for Difference:** $[-\$25,028.35, -\$22,190.79]$
- **Finding:** **Reject $H_0$**. Smokers average **\$32,050.23** in annual charges compared to **\$8,440.66** for non-smokers—a surcharge of **+\$23,609.57** (3.80× the non-smoker baseline).

### 2. Kruskal-Wallis Test: Geographic Region Variation
- **Hypotheses:** $H_0: \theta_{\text{NE}} = \theta_{\text{NW}} = \theta_{\text{SE}} = \theta_{\text{SW}}$ vs. $H_1:$ At least one region median differs
- **Test Results:** $\chi^2 = 4.6225, df = 3, p = 0.2016$
- **Finding:** **Fail to Reject $H_0$**. With $p = 0.2016 > 0.05$, there is no statistically significant difference in median healthcare expenditures across the four US geographic regions.

### 3. Correlation Structure
- **Smoking status** is the primary driver of charges ($r \approx 0.79$).
- **Age** ($r = 0.2983$) and **BMI** ($r = 0.1984$) display moderate positive linear relationships with charges.
- **Children** ($r = 0.0674$) exhibits a weak positive relationship.

---

## 📐 Regression Model and Performance

### Model Specification

$$\begin{aligned}
\widehat{\text{Charges}} &= -11,936.56 + 256.76 \times \text{age} - 129.48 \times (\text{sex} == \text{male}) \\
&+ 339.25 \times \text{bmi} + 474.82 \times \text{children} + 23,847.33 \times (\text{smoker} == \text{yes}) \\
&- 349.23 \times (\text{region} == \text{northwest}) - 1,035.27 \times (\text{region} == \text{southeast}) \\
&- 960.08 \times (\text{region} == \text{southwest})
\end{aligned}$$

### Performance Metrics

| Metric | Value | Description |
|:---|:---|:---|
| **Multiple $R^2$** | **75.07%** | Explains three-quarters of total cost variance |
| **Adjusted $R^2$** | **74.92%** | Penalizes model complexity; confirms predictors add genuine signal |
| **Residual Standard Error (RSE)** | **\$6,062** | Standard deviation of residuals on 1,328 degrees of freedom |
| **Root Mean Squared Error (RMSE)** | **\$6,043.85** | Overall prediction error scale across the dataset |
| **Mean Absolute Error (MAE)** | **\$4,173.49** | Average absolute prediction error |
| **Overall F-Statistic** | **$F = 500, p < 2.2 \times 10^{-16}$** | Model is highly statistically significant |

### Key Predictor Takeaways
- **Smoking (`smoker:yes`):** Adds **+\$23,847.33** ($p < 2 \times 10^{-16}$) — the dominant expenditure factor.
- **Body Mass Index (`bmi`):** Adds **+\$339.25** per unit BMI ($p < 2 \times 10^{-16}$).
- **Age (`age`):** Adds **+\$256.76** per additional year of age ($p < 2 \times 10^{-16}$).
- **Covered Children (`children`):** Adds **+\$474.82** per child ($p = 0.0006$).
- **Biological Sex (`sex:male`):** $-\$129.48$ ($p = 0.698$) — Not statistically significant.

---

## 📁 Project Structure

```text
DAprojects/
├── _quarto.yml                     # Quarto project rendering settings
├── LICENSE                         # Standard MIT License (2026)
├── README.md                       # Master project documentation
├── data/
│   └── insurance.csv               # Raw dataset (1,338 records)
├── output/
│   ├── insurance_cleaned.csv       # Cleaned, deduplicated dataset (1,337 records)
│   ├── insurance_model.rds         # Serialized OLS regression model
│   └── plots/                      # Publication-grade ggplot2 figure exports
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
│   ├── README.md                   # R script documentation and execution guide
│   ├── import_data.R               # Step 1: Data ingestion and schema inspection
│   ├── data_cleaning.R             # Step 2: Quality audit, deduplication, factor conversion
│   ├── eda.R                       # Step 3: Descriptive statistics and correlation analysis
│   ├── visualization.R             # Step 4: 8 high-resolution ggplot2 visualizations
│   ├── hypothesis_testing.R        # Step 5: Welch t-test & Kruskal-Wallis test
│   ├── regression.R                # Step 6: OLS multiple linear regression model
│   └── prediction.R                # Step 7: Prediction scoring & Intelligence Lab benchmarks
├── dashboard/
│   ├── index.qmd                   # Master multi-tab Quarto dashboard source
│   ├── index.html                  # Compiled standalone HTML dashboard
│   └── index_files/                # Supporting CSS, JS, and widget libraries
└── screenshots/                    # Genuine dashboard captures
    ├── overview.png                # Dashboard overview tab
    ├── visualizations.png          # Visualizations tab
    ├── hypothesis-testing.png      # Hypothesis testing tab
    ├── regression.png              # Regression analysis tab
    └── intelligence-lab.png        # Cost Intelligence Lab tab
```

---

## 🚀 Installation & Execution Instructions

### 1. Prerequisites & Package Installation

Ensure R is installed (version 4.2+ recommended). Install required packages from CRAN:

```r
install.packages(c("dplyr", "tidyr", "ggplot2", "scales", "plotly", "DT"))
```

### 2. Executing R Scripts Sequentially

Run the full analytical pipeline from the project root directory:

```powershell
# 1. Data Import & Schema Validation
Rscript R/import_data.R

# 2. Data Cleaning & Deduplication (creates output/insurance_cleaned.csv)
Rscript R/data_cleaning.R

# 3. Exploratory Data Analysis & Correlations
Rscript R/eda.R

# 4. Generate & Save Figures (creates output/plots/*.png)
Rscript R/visualization.R

# 5. Statistical Hypothesis Testing
Rscript R/hypothesis_testing.R

# 6. Fit & Save OLS Regression Model (creates output/insurance_model.rds)
Rscript R/regression.R

# 7. Run Prediction Engine & Intelligence Lab Benchmarks
Rscript R/prediction.R
```

### 3. Rendering the Interactive Dashboard

Compile the responsive Quarto dashboard:

```powershell
quarto render dashboard/index.qmd
```

Launch the rendered HTML dashboard in your default browser:

```powershell
Start-Process "dashboard\index.html"
```

---

## ⚠️ Limitations & Future Improvements

### Limitations
1. **Academic Scope:** Designed as an educational project for the B.Tech Computer Science & Engineering Data Analytics curriculum.
2. **Simplified Features:** Real-world insurance actuarial pricing models evaluate thousands of features including clinical diagnoses (ICD-10 codes), prescription drugs, and family medical histories.
3. **Non-Linear Interactions:** While linear regression explains 75.07% of variance, strong non-linear interaction exists between high BMI ($\ge 30$) and smoking status.

### Future Improvements
- **Non-Linear & Interaction Terms:** Model the explicit interaction between `bmi` and `smoker` ($\text{bmi} \times \text{smoker}$) to capture compound cost spikes.
- **Tree-Based Models:** Train and benchmark Random Forest and XGBoost regression models against OLS.
- **Log Transformation:** Model $\log(\text{charges})$ to address right-skewness in annual healthcare charges.

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
