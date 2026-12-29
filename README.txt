# Supermarket Sales Analysis

## Project Overview

This project focuses on analysing supermarket sales data to understand business performance, product sales, customer purchasing behaviour and revenue trends.

The project uses SQL Server and Python to perform data exploration, data cleaning, statistical analysis and data visualization.

## Project Objectives

- Analyse overall supermarket sales performance.
- Compare sales performance across different branches.
- Identify the highest-performing product lines.
- Understand customer purchasing behaviour.
- Analyse sales trends across dates and time periods.
- Identify meaningful business insights from the dataset.

## Dataset Information

- **Dataset:** Supermarket Sales
- **Source:** https://kaggle.com
- **Rows:** 1000
- **Columns:** 17
- **Database:** Super_Market_Analysis
- **SQL Table:** dbo.tbl_SM_Analysis

## Tools and Technologies

- Microsoft SQL Server
- SQL
- Python
- Jupyter Notebook
- Pandas
- NumPy
- Matplotlib
- Seaborn
- SQLAlchemy
- pyodbc

## Project Workflow

### 1. SQL Analysis

Performed SQL-based analysis covering:

- Data exploration and data-quality checks
- Basic business analysis
- Branch and city analysis
- Product line analysis
- Customer analysis
- Date and time analysis
- Advanced SQL analysis

### 2. Python Analysis

Performed Python-based analysis covering:

- Python fundamentals
- SQL Server connectivity
- Pandas data exploration
- Data cleaning and validation
- Business analysis
- Date and time analysis
- Statistical analysis
- Data visualization

## Key Business Findings

1. **Branch Performance:** **Branch Giza (Naypyitaw)** generated the highest total revenue at **$110,568.71**, though overall sales remain well-balanced across all three branches.
2. **Product Line Performance:** **Food and beverages** led in total revenue (**$56,144.84**), while **Electronic accessories** led in total units sold (**971 units**).
3. **Customer Behaviour:** Revenue is nearly evenly split between **Member (58.7%)** and **Normal (41.3%)** customers, showing strong loyalty alongside steady walk-in traffic.
4. **Payment Behaviour:** **Ewallet (34.5%)** and **Cash (34.4%)** are the most frequently used payment channels across all branches.
5. **Time-Based Sales Behaviour:** Store traffic builds through the afternoon and peaks at **19:00** (**113 transactions**), reflecting strong post-work shopping demand.

## Project Visualizations

The `Charts/` folder contains the visualizations created during the analysis:

- `branch_sales.png` – Branch-wise sales analysis
- `product_line_sales.png` – Product-line-wise sales analysis
- `monthly_revenue.png` – Monthly revenue trends
- `customer_analysis.png` – Customer analysis
- `payment_analysis.png` – Payment method analysis
- `hourly_transactions.png` – Hourly transaction analysis
- `project_results.png` – Key project results summary
- `dashboard_or_visuals.png` – Full visual executive dashboard

## Project Structure

- `SQL/` – SQL analysis scripts.
- `Notebooks/` – Python Jupyter notebooks.
- `Data/` – Dataset files.
- `Charts/` – Exported visualizations.
- `Screenshots/` – Selected project screenshots.

## How to Run the Project

1. Install Python and Jupyter Notebook.
2. Install the required Python libraries listed in `requirements.txt`.
3. Install a compatible Microsoft SQL Server ODBC driver.
4. Configure your own SQL Server connection settings.
5. Open the notebooks in the `Notebooks/` folder.
6. Follow the notebooks in numerical order.

## Conclusion

This project provided practical experience in SQL querying, Python-based data analysis, data cleaning, exploratory data analysis, statistical analysis and visualization.

The analysis helped identify supermarket sales patterns and derive business insights related to branches, product lines and customer purchasing behaviour.
