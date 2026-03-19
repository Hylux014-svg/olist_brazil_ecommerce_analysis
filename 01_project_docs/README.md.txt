# olist_brazil_ecommerce_analysis
## Project Overview
This project conducts an end-to-end e-commerce data analysis based on the public Olist Brazilian E-commerce Dataset from Kaggle. It uses **SQL** for data extraction and cleaning, **Python** for data processing and exploratory analysis, and **Power BI** to build an interactive visualization dashboard. The analysis covers user behavior, sales patterns, and product value, with the goal of identifying business growth opportunities and delivering actionable operational strategies.
- Data Source: Kaggle Olist Brazilian E-commerce Dataset
- Data Time Range: September 2016 - August 2018

## Tech Stack
- Data Extraction & Cleaning: SQL (MySQL)
- Data Processing & Analysis: Python (Pandas, NumPy)
- Visualization & Reporting: Power BI, Matplotlib, Seaborn
- Version Control: Git, GitHub

## Project Directory Structure

## Core Analysis Modules
1. **Customer Value Segmentation**: RFM model-based customer grouping, quantifying the value contribution and behavioral characteristics of different customer segments
2. **Sales Trend Insights**: Multi-dimensional time series analysis (daily/weekly/monthly/quarterly) to identify sales cycles and new customer growth patterns
3. **Product Value Matrix**: Product heat scoring system to identify the correlation between blockbuster product sales performance and customer satisfaction
4. **Customer Acquisition & Conversion**: Analysis of new customer first-order behavior, breaking down drivers of first-order sales contribution and Average Order Value (AOV)

## Quick Start
1. **Environment Setup**: Install Python dependencies with `pip install -r 01_project_docs/requirements.txt`
2. **Data Acquisition**: Download the Olist Brazilian E-commerce Dataset from Kaggle and place it in the `raw_data/` folder
3. **Data Processing**: Run `03_notebooks/01_data_cleaning.ipynb` to complete data cleaning and output standardized datasets to `02_data_processed/`
4. **Analysis Execution**: Run the analysis notebooks in `03_notebooks/` in order to review the full analysis logic
5. **Visualization & Reporting**: Open `04_visualizations/Olist_Ecommerce_Analysis.pbix` to view the full interactive Power BI dashboard

## Key Project Outcomes
- Built an RFM model with 6 customer segments, identifying that New Active Customers account for 75.3% of the user base and contribute over 80% of total revenue
- Developed a multi-dimensional sales trend dashboard, identifying weekly/monthly sales peak patterns to support inventory and operational planning
- Completed value assessment for 30+ product categories, identifying high-performing core categories including health & beauty, luggage & accessories, and pet supplies
- Delivered 4 actionable e-commerce optimization recommendations covering customer retention, product selection, and regional operations

## Copyright Notice
This project is for data analysis learning and portfolio demonstration purposes only. The raw dataset is sourced from the public Olist Dataset on Kaggle.