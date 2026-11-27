# ==============================================================================
# Project: Medical Insurance Cost Analysis and Prediction Using R
# File: R/visualization.R
# Purpose: Generate ggplot2 data visualizations and Plotly interactive charts
# Academic Context: 5th-Semester B.Tech CSE Data Analytics
# ==============================================================================

suppressPackageStartupMessages({
  library(ggplot2)
  library(scales)
})

# Custom professional minimalist ggplot2 theme
theme_medical <- function() {
  theme_minimal(base_size = 12) +
    theme(
      plot.title = element_text(face = "bold", size = 14, color = "#1a365d", margin = margin(b = 6)),
      plot.subtitle = element_text(size = 11, color = "#4a5568", margin = margin(b = 10)),
      plot.caption = element_text(size = 9, color = "#718096", margin = margin(t = 8)),
      axis.title = element_text(face = "bold", size = 11, color = "#2d3748"),
      axis.text = element_text(size = 10, color = "#4a5568"),
      panel.grid.minor = element_blank(),
      panel.grid.major = element_line(color = "#e2e8f0", linewidth = 0.5),
      legend.position = "top",
      legend.title = element_text(face = "bold", size = 10),
      legend.text = element_text(size = 10),
      plot.background = element_rect(fill = "#ffffff", color = NA),
      panel.background = element_rect(fill = "#ffffff", color = NA)
    )
}

# Main function to build and save all 8 required visualizations
generate_all_visualizations <- function(data_path = "output/insurance_cleaned.csv", 
                                        output_dir = "output/plots") {
  # Path adjustment
  if (!file.exists(data_path)) {
    if (file.exists("../output/insurance_cleaned.csv")) {
      data_path <- "../output/insurance_cleaned.csv"
      output_dir <- "../output/plots"
    } else if (file.exists("data/insurance.csv")) {
      data_path <- "data/insurance.csv"
    } else {
      data_path <- "../data/insurance.csv"
    }
  }
  
  if (!dir.exists(output_dir)) {
    dir.create(output_dir, recursive = TRUE)
  }
  
  df <- read.csv(data_path, stringsAsFactors = TRUE)
  plots <- list()
  
  cat("Generating 8 publication-quality visualizations using ggplot2...\n\n")
  
  # ----------------------------------------------------------------------------
  # 1. Age Distribution Histogram
  # ----------------------------------------------------------------------------
  p1 <- ggplot(df, aes(x = age)) +
    geom_histogram(binwidth = 2, fill = "#3182ce", color = "#ffffff", alpha = 0.85) +
    geom_vline(aes(xintercept = mean(age)), color = "#e53e3e", linetype = "dashed", linewidth = 1) +
    annotate("text", x = mean(df$age) + 3, y = 120, 
             label = paste("Mean Age:", round(mean(df$age), 1)), color = "#e53e3e", fontface = "bold") +
    scale_x_continuous(breaks = seq(15, 65, by = 5)) +
    labs(
      title = "Distribution of Policyholder Age",
      subtitle = "Uniform distribution across working ages (18-64) with peak at early adulthood (18-19)",
      x = "Age (Years)",
      y = "Patient Count",
      caption = "Source: Medical Insurance Dataset | N = 1,337"
    ) +
    theme_medical()
  
  plots$age_dist <- p1
  ggsave(file.path(output_dir, "fig1_age_distribution.png"), p1, width = 8, height = 5, dpi = 300)
  cat("Saved: fig1_age_distribution.png\n")
  
  # ----------------------------------------------------------------------------
  # 2. Insurance Charges Distribution
  # ----------------------------------------------------------------------------
  median_chg <- median(df$charges)
  mean_chg <- mean(df$charges)
  p2 <- ggplot(df, aes(x = charges)) +
    geom_histogram(binwidth = 2500, fill = "#4299e1", color = "#ffffff", alpha = 0.85) +
    geom_vline(aes(xintercept = median_chg), color = "#319795", linetype = "dashed", linewidth = 1) +
    geom_vline(aes(xintercept = mean_chg), color = "#e53e3e", linetype = "solid", linewidth = 1) +
    annotate("text", x = median_chg + 4500, y = 200, 
             label = paste("Median:\n$", format(round(median_chg), big.mark = ",")), color = "#319795", fontface = "bold") +
    annotate("text", x = mean_chg + 4500, y = 140, 
             label = paste("Mean:\n$", format(round(mean_chg), big.mark = ",")), color = "#e53e3e", fontface = "bold") +
    scale_x_continuous(labels = scales::dollar_format()) +
    labs(
      title = "Distribution of Medical Insurance Charges",
      subtitle = "Positively right-skewed; most charges fall below $15,000 with a long high-cost tail",
      x = "Annual Medical Charges (USD)",
      y = "Patient Count",
      caption = "Solid red line: Mean | Dashed teal line: Median"
    ) +
    theme_medical()
  
  plots$charges_dist <- p2
  ggsave(file.path(output_dir, "fig2_charges_distribution.png"), p2, width = 8, height = 5, dpi = 300)
  cat("Saved: fig2_charges_distribution.png\n")
  
  # ----------------------------------------------------------------------------
  # 3. BMI Distribution
  # ----------------------------------------------------------------------------
  p3 <- ggplot(df, aes(x = bmi)) +
    geom_histogram(binwidth = 1.5, fill = "#2b6cb0", color = "#ffffff", alpha = 0.85) +
    geom_vline(xintercept = 25, color = "#dd6b20", linetype = "dashed", linewidth = 0.8) +
    geom_vline(xintercept = 30, color = "#e53e3e", linetype = "solid", linewidth = 1) +
    annotate("rect", xmin = 15, xmax = 24.9, ymin = 0, ymax = Inf, fill = "#38a169", alpha = 0.08) +
    annotate("rect", xmin = 25, xmax = 29.9, ymin = 0, ymax = Inf, fill = "#dd6b20", alpha = 0.08) +
    annotate("rect", xmin = 30, xmax = 55, ymin = 0, ymax = Inf, fill = "#e53e3e", alpha = 0.08) +
    annotate("text", x = 21, y = 120, label = "Normal", color = "#2f855a", fontface = "bold") +
    annotate("text", x = 27.5, y = 120, label = "Overweight", color = "#c05621", fontface = "bold") +
    annotate("text", x = 36, y = 120, label = "Obese (>=30)", color = "#9b2c2c", fontface = "bold") +
    labs(
      title = "Body Mass Index (BMI) Distribution",
      subtitle = "Bell-shaped normal distribution centered at 30.66; over 53% of individuals are obese",
      x = "Body Mass Index (kg/m²)",
      y = "Patient Count",
      caption = "Clinical cutoffs: Underweight (<18.5), Normal (18.5-24.9), Overweight (25-29.9), Obese (>=30)"
    ) +
    theme_medical()
  
  plots$bmi_dist <- p3
  ggsave(file.path(output_dir, "fig3_bmi_distribution.png"), p3, width = 8, height = 5, dpi = 300)
  cat("Saved: fig3_bmi_distribution.png\n")
  
  # ----------------------------------------------------------------------------
  # 4. Charges by Smoking Status (Boxplot & Data Jitter)
  # ----------------------------------------------------------------------------
  p4 <- ggplot(df, aes(x = smoker, y = charges, fill = smoker)) +
    geom_boxplot(alpha = 0.7, outlier.colour = "#718096", outlier.size = 1.5, width = 0.45) +
    stat_summary(fun = mean, geom = "point", shape = 18, size = 4, color = "#2d3748") +
    scale_fill_manual(values = c("no" = "#4299e1", "yes" = "#e53e3e"),
                      labels = c("Non-Smoker", "Smoker")) +
    scale_y_continuous(labels = scales::dollar_format()) +
    scale_x_discrete(labels = c("Non-Smoker\n(N=1,063)", "Smoker\n(N=274)")) +
    labs(
      title = "Medical Charges by Smoking Status",
      subtitle = "Smokers incur dramatic cost premiums (Mean: $32,050 vs $8,441 for non-smokers)",
      x = "Smoking Status",
      y = "Annual Charges (USD)",
      caption = "Diamond marker indicates group mean | Horizontal bar indicates group median"
    ) +
    theme_medical() +
    theme(legend.position = "none")
  
  plots$charges_by_smoker <- p4
  ggsave(file.path(output_dir, "fig4_charges_by_smoker.png"), p4, width = 8, height = 5, dpi = 300)
  cat("Saved: fig4_charges_by_smoker.png\n")
  
  # ----------------------------------------------------------------------------
  # 5. Charges by Region (Boxplot & Regional Summary)
  # ----------------------------------------------------------------------------
  p5 <- ggplot(df, aes(x = region, y = charges, fill = region)) +
    geom_boxplot(alpha = 0.75, width = 0.5, outlier.size = 1.2) +
    stat_summary(fun = mean, geom = "point", shape = 23, size = 3, fill = "white", color = "black") +
    scale_fill_manual(values = c("northeast" = "#63b3ed", "northwest" = "#4299e1", 
                                 "southeast" = "#3182ce", "southwest" = "#2b6cb0")) +
    scale_y_continuous(labels = scales::dollar_format()) +
    scale_x_discrete(labels = c("Northeast", "Northwest", "Southeast", "Southwest")) +
    labs(
      title = "Medical Charges Across Geographic Regions",
      subtitle = "Southeast displays slightly higher mean charges due to higher smoker and obesity prevalence",
      x = "Geographic Region",
      y = "Annual Charges (USD)",
      caption = "White diamond indicates mean | Southeast mean: $14,735 vs Southwest mean: $12,347"
    ) +
    theme_medical() +
    theme(legend.position = "none")
  
  plots$charges_by_region <- p5
  ggsave(file.path(output_dir, "fig5_charges_by_region.png"), p5, width = 8, height = 5, dpi = 300)
  cat("Saved: fig5_charges_by_region.png\n")
  
  # ----------------------------------------------------------------------------
  # 6. Age vs Charges Scatter Plot (Color by Smoker Status)
  # ----------------------------------------------------------------------------
  p6 <- ggplot(df, aes(x = age, y = charges, color = smoker)) +
    geom_point(alpha = 0.6, size = 2) +
    geom_smooth(method = "lm", se = FALSE, linewidth = 1.2) +
    scale_color_manual(values = c("no" = "#3182ce", "yes" = "#e53e3e"),
                       name = "Smoking Status:",
                       labels = c("Non-Smoker", "Smoker")) +
    scale_y_continuous(labels = scales::dollar_format()) +
    scale_x_continuous(breaks = seq(20, 60, by = 10)) +
    labs(
      title = "Relationship Between Age and Medical Charges",
      subtitle = "Charges increase linearly with age across both groups, with a constant smoker surcharge",
      x = "Age (Years)",
      y = "Annual Charges (USD)",
      caption = "Trend lines represent separate Ordinary Least Squares (OLS) linear fits"
    ) +
    theme_medical()
  
  plots$age_vs_charges <- p6
  ggsave(file.path(output_dir, "fig6_age_vs_charges.png"), p6, width = 8, height = 5, dpi = 300)
  cat("Saved: fig6_age_vs_charges.png\n")
  
  # ----------------------------------------------------------------------------
  # 7. BMI vs Charges Scatter Plot (Interaction with Smoking)
  # ----------------------------------------------------------------------------
  p7 <- ggplot(df, aes(x = bmi, y = charges, color = smoker)) +
    geom_point(alpha = 0.6, size = 2) +
    geom_smooth(method = "lm", se = FALSE, linewidth = 1.2) +
    geom_vline(xintercept = 30, linetype = "dashed", color = "#718096", linewidth = 0.8) +
    annotate("text", x = 30.5, y = 62000, label = "Obesity Cutoff (BMI = 30)", hjust = 0, color = "#4a5568", fontface = "italic") +
    scale_color_manual(values = c("no" = "#3182ce", "yes" = "#e53e3e"),
                       name = "Smoking Status:",
                       labels = c("Non-Smoker", "Smoker")) +
    scale_y_continuous(labels = scales::dollar_format()) +
    labs(
      title = "Relationship Between BMI and Medical Charges",
      subtitle = "Strong interaction effect: High BMI drastically multiplies charges for smokers above BMI 30",
      x = "Body Mass Index (kg/m²)",
      y = "Annual Charges (USD)",
      caption = "BMI >= 30 combined with smoking triggers top-tier medical costs ($30,000 - $60,000+)"
    ) +
    theme_medical()
  
  plots$bmi_vs_charges <- p7
  ggsave(file.path(output_dir, "fig7_bmi_vs_charges.png"), p7, width = 8, height = 5, dpi = 300)
  cat("Saved: fig7_bmi_vs_charges.png\n")
  
  # ----------------------------------------------------------------------------
  # 8. Correlation Heatmap
  # ----------------------------------------------------------------------------
  # Prepare numeric matrix including dummy variables
  df_num <- data.frame(
    Age = df$age,
    BMI = df$bmi,
    Children = df$children,
    Smoker_Yes = ifelse(df$smoker == "yes", 1, 0),
    Male = ifelse(df$sex == "male", 1, 0),
    Charges = df$charges
  )
  cor_mat <- round(cor(df_num), 2)
  
  # Convert correlation matrix to long format for ggplot heatmap
  cor_df <- as.data.frame(as.table(cor_mat))
  names(cor_df) <- c("Var1", "Var2", "Correlation")
  
  p8 <- ggplot(cor_df, aes(x = Var1, y = Var2, fill = Correlation)) +
    geom_tile(color = "white", linewidth = 1) +
    geom_text(aes(label = sprintf("%.2f", Correlation)), color = ifelse(abs(cor_df$Correlation) > 0.45, "white", "#1a202c"), fontface = "bold", size = 4) +
    scale_fill_gradient2(low = "#e53e3e", mid = "#f7fafc", high = "#2b6cb0",
                         midpoint = 0, limit = c(-1, 1), name = "Pearson (r)") +
    labs(
      title = "Feature Correlation Matrix Heatmap",
      subtitle = "Smoking displays the strongest linear correlation with charges (r = 0.79)",
      x = "",
      y = "",
      caption = "Correlation values range from -1 (perfect negative) to +1 (perfect positive)"
    ) +
    theme_medical() +
    theme(
      axis.text.x = element_text(angle = 45, hjust = 1, face = "bold"),
      axis.text.y = element_text(face = "bold"),
      panel.grid.major = element_blank()
    )
  
  plots$corr_heatmap <- p8
  ggsave(file.path(output_dir, "fig8_correlation_heatmap.png"), p8, width = 8, height = 6, dpi = 300)
  cat("Saved: fig8_correlation_heatmap.png\n\n")
  
  cat("All 8 visualizations successfully rendered and saved to:", output_dir, "\n")
  return(plots)
}

# Execute visualization pipeline
vis_plots <- generate_all_visualizations()
