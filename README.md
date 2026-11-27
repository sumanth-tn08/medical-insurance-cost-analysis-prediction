# 🏥 Medical Insurance Cost Analysis & Prediction

> **Turning insurance data into insights through statistical analysis, regression modeling, and interactive cost intelligence.**

---

An end-to-end data analytics portfolio project built in **R** that investigates the demographic, lifestyle, and health risk factors driving annual healthcare expenditures. Combining rigorous statistical hypothesis testing, econometric Multiple Linear Regression, and a responsive **Quarto Dashboard**, the project features the **Insurance Cost Intelligence Lab**—a real-time decision-support tool that simulates what-if scenarios, breaks down individual cost drivers, and compares risk profiles with genuine 95% prediction intervals.

---

## 🖥️ Dashboard Preview

Experience the multi-tab interactive Quarto dashboard compiled directly from R:

### 1. Dashboard Overview
![Dashboard Overview](screenshots/overview.png)
*Executive summary displaying key metric cards, demographic distributions, and baseline cost summaries.*

### 2. Exploratory Data Analysis & Visualizations
![Exploratory Data Analysis](screenshots/visualizations.png)
*Interactive Plotly charts exploring relationships between age, BMI, tobacco smoking, and medical charges.*

### 3. Statistical Hypothesis Testing
![Statistical Hypothesis Testing](screenshots/hypothesis-testing.png)
*Welch's two-sample t-test (smokers vs. non-smokers) and non-parametric Kruskal-Wallis test across US geographic regions.*

### 4. Regression Analysis
![Regression Analysis](screenshots/regression.png)
*Ordinary Least Squares (OLS) model estimation, residual diagnostics, and goodness-of-fit evaluations.*

### 5. Insurance Cost Intelligence Lab
![Insurance Cost Intelligence Lab](screenshots/intelligence-lab.png)
*Interactive What-If simulator, exact factor cost breakdown, and side-by-side profile comparison with 95% prediction intervals.*

---

## 🌟 What Makes This Project Different?

| Area | Traditional Academic Project | This Analytics Project |
|:---|:---|:---|
| **Data Cleaning** | Basic inspection without audit | Comprehensive missingness check, clinical domain range verification, and automated deduplication (row 582) |
| **Exploratory Data Analysis** | Basic summary statistics | Parametric and non-parametric summaries, group cross-tabulations, covariance, and Pearson correlation matrices |
| **Data Visualization** | Static base plots | 8 publication-grade `ggplot2` figures plus interactive `plotly` dashboard charts with custom hover tooltips |
| **Hypothesis Testing** | Theoretical assumptions | Formal Welch's two-sample t-test ($p < 2.2 \times 10^{-16}$) and Kruskal-Wallis rank-sum test ($p = 0.2016$) at $\alpha = 0.05$ |
| **Regression Modeling** | Untested fit | Ordinary Least Squares (OLS) multiple linear regression with coefficient significance testing and multicollinearity audit |
| **Model Evaluation** | Single metric ($R^2$ only) | Comprehensive evaluation: Multiple $R^2$ (75.07%), Adjusted $R^2$ (74.92%), RMSE ($6,043.85), MAE ($4,173.49), and RSE ($6,062) |
| **Cost Prediction** | Static point estimates | Point predictions paired with mathematically exact 95% prediction intervals matching `predict.lm()` |
| **What-if Scenario Simulator** | Absent | Real-time browser controls modifying age, BMI, smoking, children, sex, and region with instant recalculation |
| **Cost Impact Breakdown** | Absent | Exact OLS factor decomposition allocating premium differences to individual demographic and lifestyle variables |
| **Two-Customer Comparison** | Absent | Side-by-side customer profile evaluation with risk delta calculations and empirical tier classifications |

---

## 🔬 Insurance Cost Intelligence Lab

The standout capability of this project is the **Insurance Cost Intelligence Lab**, an interactive decision-support module built into the dashboard and reproducible via command-line R:

```text
┌───────────────────────────────────────────────────────────────────────────┐
│                     INSURANCE COST INTELLIGENCE LAB                       │
├──────────────────────────────┬────────────────────────────────────────────┤
│ 1. What-If Scenario          │ Modify sliders (age, BMI, dependents) and  │
│    Simulator                 │ toggles (smoking, sex, region) to observe  │
│                              │ real-time changes in predicted premiums.   │
├──────────────────────────────┼────────────────────────────────────────────┤
│ 2. Cost Impact               │ Quantifies exact factor dollar impact:     │
│    Breakdown                 │   Δ Predicted Charges = Σ [ β_j × Δ X_j ]  │
│                              │ Visualized in a horizontal divergence bar. │
├──────────────────────────────┼────────────────────────────────────────────┤
│ 3. Two-Customer              │ Side-by-side risk evaluation with exact    │
│    Comparison                │ 95% Prediction Intervals (PI) accounting   │
│                              │ for parameter and individual variance.     │
├──────────────────────────────┼────────────────────────────────────────────┤
│ 4. Empirical Cost            │ Categorizes risk profiles against dataset  │
│    Tiers                     │ quartiles: Low, Moderate, High, Very High. │
└──────────────────────────────┴────────────────────────────────────────────┘
```

### Four Empirical Cost Categories
Based on the empirical quartiles of the cleaned dataset ($N = 1,337$):
- 🟢 **Tier 1 — Low Cost Burden:** Charges $< \$4,746.34$ ($< Q_1$)
- 🟡 **Tier 2 — Moderate Baseline:** Charges between $\$4,746.34$ and $\$9,386.16$ ($Q_1$ to Median)
- 🟠 **Tier 3 — Elevated Cost:** Charges between $\$9,386.16$ and $\$16,657.72$ (Median to $Q_3$)
- 🔴 **Tier 4 — High / Catastrophic:** Charges $> \$16,657.72$ ($> Q_3$)

> **Important Note:** Model-based associations reflect statistical relationships observed in the dataset and do not establish direct clinical causation.

---

## 📊 Dataset Information

- **Dataset File:** [`data/insurance.csv`](data/insurance.csv)
- **Original Observations:** 1,338 rows, 7 columns
- **Missing Values:** 0 (100% complete across all attributes)
- **Duplicate Records:** Exactly 1 duplicate record identified (**Row 582**, identical to **Row 196**) and removed
- **Cleaned Observations:** 1,337 rows, 7 columns (saved to [`output/insurance_cleaned.csv`](output/insurance_cleaned.csv))

### Attribute Dictionary

| Attribute | Data Type | Description | Domain / Values | Sample Summary |
|:---|:---|:---|:---|:---|
| `age` | Integer | Age of primary beneficiary | 18 – 64 years | Mean: 39.22 years |
| `sex` | Categorical | Biological sex of beneficiary | `female`, `male` | 49.5% Female, 50.5% Male |
| `bmi` | Numeric | Body Mass Index ($\text{kg/m}^2$) | 15.96 – 53.13 $\text{kg/m}^2$ | Mean: 30.66, Median: 30.40 |
| `children` | Integer | Dependent children covered | 0 – 5 dependents | 42.9% have 0 children |
| `smoker` | Categorical | Tobacco smoking habit | `no`, `yes` | 79.5% Non-smokers, 20.5% Smokers |
| `region` | Categorical | US geographic residential zone | `northeast`, `northwest`, `southeast`, `southwest` | Balanced (~25% per zone) |
| `charges` | Numeric | Annual medical costs billed (USD) | \$1,121.87 – \$63,770.43 | Mean: \$13,279.12, Median: \$9,386.16 |

---

## 📈 Key Analytical Findings

### 1. Smoking Status Impact on Medical Charges
Tobacco smoking is overwhelmingly the primary determinant of healthcare costs:

| Group | Record Count | Mean Annual Charges | Median Charges | Standard Deviation |
|:---|:---:|:---:|:---:|:---:|
| **Non-Smokers** | 1,063 | **\$8,440.66** | \$7,345.41 | \$5,993.78 |
| **Smokers** | 274 | **\$32,050.23** | \$34,456.35 | \$11,541.55 |
| **Difference** | — | **+\$23,609.57 (+279.7%)** | **+\$27,110.94** | **3.80× Non-Smoker Baseline** |

### 2. Correlation with Insurance Charges

| Predictor | Pearson Correlation ($r$) | Direction | Practical Insight |
|:---|:---:|:---:|:---|
| **`smoker`** | **+0.79** | Very Strong Positive | Overwhelmingly dominant driver of catastrophic medical costs |
| **`age`** | **+0.2983** | Moderate Positive | Cumulative biological aging steadily increases healthcare usage |
| **`bmi`** | **+0.1984** | Moderate Positive | Weight category correlates positively; compounded when combined with smoking |
| **`children`** | **+0.0674** | Weak Positive | Minor baseline cost increment per dependent covered |

### 3. Welch's Two-Sample t-Test (Smoker vs. Non-Smoker)

| Hypothesis | Test Statistic ($t$) | Degrees of Freedom ($df$) | $p$-Value | 95% Confidence Interval | Decision |
|:---|:---:|:---:|:---:|:---:|:---:|
| $H_0: \mu_{\text{smoker}} = \mu_{\text{non-smoker}}$ | **-32.742** | 311.88 | **$< 2.2 \times 10^{-16}$** | [-\$25,028.35, -\$22,190.79] | **Reject $H_0$** |

*Conclusion:* The observed \$23,609.57 difference in average annual medical expenses between smokers and non-smokers is statistically significant.

### 4. Kruskal-Wallis Test (Across 4 Geographic Regions)

| Hypothesis | Test Statistic ($\chi^2$) | Degrees of Freedom ($df$) | $p$-Value | Median Charges by Region | Decision |
|:---|:---:|:---:|:---:|:---|:---:|
| $H_0: \theta_{\text{NE}} = \theta_{\text{NW}} = \theta_{\text{SE}} = \theta_{\text{SW}}$ | **4.6225** | 3 | **0.2016** | NE: \$10,058 \| NW: \$8,966 \| SE: \$9,294 \| SW: \$8,799 | **Fail to Reject $H_0$** |

*Conclusion:* Because $p = 0.2016 > 0.05$, there is no statistically significant difference in median healthcare expenditures across the four US geographic regions.

---

## 📐 Regression Model & Performance

An Ordinary Least Squares (OLS) Multiple Linear Regression model was estimated using the cleaned dataset:

$$\begin{aligned}
\widehat{\text{Charges}} &= -11,936.56 + 256.76 \times \text{age} - 129.48 \times (\text{sex} == \text{male}) \\
&+ 339.25 \times \text{bmi} + 474.82 \times \text{children} + 23,847.33 \times (\text{smoker} == \text{yes}) \\
&- 349.23 \times (\text{region} == \text{northwest}) - 1,035.27 \times (\text{region} == \text{southeast}) \\
&- 960.08 \times (\text{region} == \text{southwest})
\end{aligned}$$

### Model Performance Metrics

| Evaluation Metric | Value | Practical Interpretation |
|:---|:---:|:---|
| **Multiple $R^2$** | **75.07%** | Explains three-quarters of the total variance in medical charges |
| **Adjusted $R^2$** | **74.92%** | Penalizes parameter count; confirms predictors add meaningful signal |
| **Residual Standard Error (RSE)** | **\$6,062** | Standard deviation of residuals on 1,328 degrees of freedom |
| **Root Mean Squared Error (RMSE)** | **\$6,043.85** | Typical prediction error across the dataset |
| **Mean Absolute Error (MAE)** | **\$4,173.49** | Average absolute deviation between actual and predicted charges |
| **Overall $F$-Statistic** | **500.8 ($p < 2.2 \times 10^{-16}$)** | Overall regression relationship is highly statistically significant |

### Key Predictor Takeaways
- **Smoking Status (`smoker:yes`):** Adds **+\$23,847.33** ($p < 2 \times 10^{-16}$) holding other variables constant.
- **Body Mass Index (`bmi`):** Adds **+\$339.25** per unit BMI ($p < 2 \times 10^{-16}$).
- **Age (`age`):** Adds **+\$256.76** per additional year of age ($p < 2 \times 10^{-16}$).
- **Covered Children (`children`):** Adds **+\$474.82** per dependent child ($p = 0.0006$).
- **Biological Sex (`sex:male`):** Difference of $-\$129.48$ ($p = 0.698$) is not statistically significant.

> **Disclaimer:** This regression model provides empirical baseline estimates for analytical study. It is not intended for commercial insurance underwriting or individual clinical pricing.

---

## 💻 Technology Stack

| Layer | Technology | Usage in Project |
|:---|:---|:---|
| **Statistical Computing** | **R (v4.6.2)** | Core programming language for econometric modeling, statistical testing, and prediction |
| **Data Manipulation** | `dplyr`, `tidyr` | Filtering, deduplication, group summaries, covariance, and correlation computations |
| **Data Visualization** | `ggplot2` | Generating 8 publication-grade static figures exported to `output/plots/` |
| **Interactive Charts** | `plotly` | Client-side interactive charts with tooltips and dynamic zooming in the dashboard |
| **Data Tables** | `DT` | Searchable, sortable, and paginated interactive dataset viewer |
| **Dashboard Framework** | **Quarto** | Compiling the responsive dashboard (`dashboard/index.qmd` $\rightarrow$ `dashboard/index.html`) |
| **Frontend Styling** | **HTML, CSS, JS** | Custom card layouts, responsive sliders, badges, and real-time JavaScript prediction calculator |

---

## 🔀 Project Workflow

```mermaid
flowchart TD
    A["Raw Dataset<br/>(data/insurance.csv)"] --> B["Data Import & Inspection<br/>(R/import_data.R)"]
    B --> C["Data Cleaning & Deduplication<br/>(R/data_cleaning.R)"]
    C --> D["Cleaned Dataset<br/>(output/insurance_cleaned.csv)"]
    D --> E["Exploratory Data Analysis<br/>(R/eda.R)"]
    D --> F["Data Visualization<br/>(R/visualization.R)"]
    D --> G["Hypothesis Testing<br/>(R/hypothesis_testing.R)"]
    D --> H["Multiple Linear Regression<br/>(R/regression.R)"]
    H --> I["Model Evaluation & RDS Export<br/>(output/insurance_model.rds)"]
    I --> J["Cost Prediction Engine<br/>(R/prediction.R)"]
    J --> K["Insurance Cost Intelligence Lab<br/>(What-If, Impact & Comparison)"]
    E & F & G & H & K --> L["Quarto Interactive Dashboard<br/>(dashboard/index.html)"]
```

---

## 📁 Project Structure

```text
DAprojects/
├── _quarto.yml                     # Quarto project and dashboard configuration
├── LICENSE                         # MIT License (2026)
├── README.md                       # Comprehensive portfolio documentation
├── .gitignore                      # Git exclusion rules
├── data/
│   └── insurance.csv               # Raw dataset (1,338 records)
├── output/
│   ├── insurance_cleaned.csv       # Cleaned, deduplicated dataset (1,337 records)
│   ├── insurance_model.rds         # Serialized OLS regression model
│   └── plots/                      # 8 publication-quality ggplot2 figure exports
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
│   ├── README.md                   # R environment setup and script execution guide
│   ├── import_data.R               # Step 1: Data import and schema exploration
│   ├── data_cleaning.R             # Step 2: Quality audit, deduplication, factor encoding
│   ├── eda.R                       # Step 3: Descriptive statistics, covariance, correlation
│   ├── visualization.R             # Step 4: High-resolution ggplot2 visualization exports
│   ├── hypothesis_testing.R        # Step 5: Welch's t-test and Kruskal-Wallis test
│   ├── regression.R                # Step 6: OLS multiple linear regression estimation
│   └── prediction.R                # Step 7: Prediction scoring and Intelligence Lab logic
├── dashboard/
│   ├── index.qmd                   # Master multi-tab Quarto dashboard source
│   ├── index.html                  # Compiled standalone HTML dashboard
│   └── index_files/                # Supporting CSS, JS, and widget vendor libraries
└── screenshots/                    # Genuine dashboard captures
    ├── overview.png                # Dashboard overview tab
    ├── visualizations.png          # Exploratory visualizations tab
    ├── hypothesis-testing.png      # Hypothesis testing tab
    ├── regression.png              # Regression analysis tab
    └── intelligence-lab.png        # Cost Intelligence Lab tab
```

---

## 🚀 Run Locally

### 1. Prerequisites
- **R** (version 4.2 or later installed)
- **Quarto CLI** (version 1.4 or later installed)
- **Git**

### 2. Clone Repository
```bash
git clone https://github.com/sumanth-tn08/medical-insurance-cost-analysis-prediction.git
cd medical-insurance-cost-analysis-prediction
```

### 3. Install Required R Packages
Open R or RStudio and execute:
```r
install.packages(c("dplyr", "tidyr", "ggplot2", "scales", "plotly", "DT"))
```

### 4. Execute the R Analytics Pipeline
Run the 7 scripts sequentially from the repository root:
```powershell
# 1. Data Import & Schema Validation
Rscript R/import_data.R

# 2. Data Cleaning & Deduplication (generates output/insurance_cleaned.csv)
Rscript R/data_cleaning.R

# 3. Exploratory Data Analysis & Correlations
Rscript R/eda.R

# 4. Generate & Save Figures (generates output/plots/*.png)
Rscript R/visualization.R

# 5. Statistical Hypothesis Testing
Rscript R/hypothesis_testing.R

# 6. Fit & Save Regression Model (generates output/insurance_model.rds)
Rscript R/regression.R

# 7. Run Prediction Engine & Intelligence Lab Benchmarks
Rscript R/prediction.R
```

### 5. Render & Launch the Dashboard
Compile the interactive Quarto dashboard into standalone HTML:
```powershell
quarto render dashboard/index.qmd
```

Open the generated dashboard in your default browser:
```powershell
# Windows PowerShell
Start-Process "dashboard\index.html"

# macOS
open dashboard/index.html

# Linux
xdg-open dashboard/index.html
```

---

## ⚠️ Limitations & Future Improvements

### Limitations
- **Cross-Sectional Dataset:** The dataset captures a demographic cross-section at a single point in time, lacking longitudinal health history.
- **Limited Predictor Features:** Real-world actuarial pricing models incorporate thousands of features including clinical diagnoses (ICD-10 codes), prescription drug histories, and family genetics.
- **Linearity Assumptions:** While OLS explains 75.07% of cost variance, the compound interaction between high BMI ($\ge 30$) and tobacco smoking exhibits non-linear acceleration.
- **Prediction Uncertainty:** Individual medical events (such as unexpected trauma or rare surgeries) introduce variance that cannot be predicted by demographic factors alone.
- **No Causal Inferences:** Model coefficients indicate observational correlations, not proven clinical causations.

### Future Improvements
- **Interaction Terms:** Incorporate explicit interaction terms ($\text{bmi} \times \text{smoker}$) to capture compound risk spikes.
- **Tree-Based Models:** Train and benchmark Random Forest, Gradient Boosting, and XGBoost models against OLS.
- **Cross-Validation:** Implement $k$-fold cross-validation to assess out-of-sample generalization.
- **Log Transformation:** Explore $\log(\text{charges})$ regression to handle right-skewness and heteroscedasticity.

---

## 📄 License & Closing

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for details.

Developed as a modern Data Analytics portfolio project demonstrating empirical research, statistical computing, econometric regression, and interactive dashboard engineering in R.

Feel free to explore the code, experiment with the [Insurance Cost Intelligence Lab](dashboard/index.html), and contribute via pull requests or issues!
