# Project Workflow
This document outlines the full execution steps of the project, with corresponding file paths, to ensure the analysis workflow is fully reproducible and traceable.

## End-to-End Workflow Overview

## Detailed Steps & Corresponding Files
### Step 1: Data Acquisition
- Action: Download the full Olist Brazilian E-commerce Dataset from Kaggle
- Storage Path: `raw_data/`
- Note: Raw datasets are NOT uploaded to GitHub. Ignore rules must be configured in `.gitignore` to avoid upload failures for large files.

### Step 2: Data Cleaning & Preprocessing
- Action:
  1. Complete multi-table joining, duplicate removal, missing value handling, and outlier filtering via SQL
  2. Standardize data formats, process datetime fields, and pre-aggregate analysis dimensions via Python
- Storage Path:
  - SQL cleaning scripts: `05_utils/sql_scripts/`
  - Data cleaning notebook: `03_notebooks/01_data_cleaning.ipynb`
  - Cleaned standardized datasets: `02_data_processed/`
- Output: Analysis-ready standardized wide tables, dimension tables, and metric tables

### Step 3: Metric Calculation & Feature Engineering
- Action:
  1. Build core business metric system: total sales, order volume, new customer count, AOV, repurchase rate, etc.
  2. Calculate analysis features including RFM metrics, product heat score, and customer lifetime value
- Storage Path:
  - Feature engineering notebook: `03_notebooks/02_feature_engineering.ipynb`
  - Metric calculation SQL scripts: `05_utils/sql_scripts/`
  - Feature and metric tables: `02_data_processed/`
- Output: Full set of features and metrics required for analysis

### Step 4: Modular In-Depth Analysis
- Action: Complete in-depth analysis, hypothesis validation, and business insight extraction for each of the 4 core modules in the analysis plan
- Storage Path:
  - RFM Customer Segmentation: `03_notebooks/03_rfm_customer_segmentation.ipynb`
  - Sales Trend Time Series Analysis: `03_notebooks/04_sales_trend_analysis.ipynb`
  - Product Heat Tiering Analysis: `03_notebooks/05_product_heat_analysis.ipynb`
  - Regional Customer Behavior Analysis: `03_notebooks/06_regional_analysis.ipynb`
- Output: Analysis conclusions, business insights, and intermediate result data for each module

### Step 5: Visualization & Reporting
- Action:
  1. Generate standalone visualization charts via Matplotlib/Seaborn, output high-resolution images
  2. Build an interactive Power BI dashboard for dynamic display of all metrics
- Storage Path:
  - Standalone visualization charts: `04_visualizations/charts/`
  - Power BI dashboard file: `04_visualizations/Olist_Ecommerce_Analysis.pbix`
  - Full analysis report: `04_visualizations/Sales_Analysis_Report.pdf`
- Output: Presentation-ready visualization deliverables

### Step 6: Documentation & Project Upload
- Action: Organize full project documentation, optimize code comments, and upload the project to the GitHub repository via Git
- Storage Path: `01_project_docs/`
- Output: A fully reproducible GitHub project repository for portfolio demonstration