# Sales Insights Dashboard (Power BI & MySQL)

An interactive Power BI dashboard built on top of a MySQL sales database to track multi-year hardware revenue, sales quantity, top customers, top products, and regional market performance.

## Problem Statement
AtliQ Hardware, a computer hardware supplier operating across multiple Indian markets, was experiencing declining sales performance and relying on manual Excel reports that made it difficult to spot regional and customer trends quickly. The goal of this project is to clean the raw transactional database and build an automated, interactive Power BI dashboard so leadership can monitor revenue, sales quantity, top-performing segments, and period-over-period trends at a glance.

## Dashboard Preview
### Overall Sales View (2017–2020)
<img width="1170" height="797" alt="Screenshot 2026-12-18 184035" src="https://github.com/user-attachments/assets/74082d57-89c6-4403-9393-ad105346cbfb" />


### Filtered View (Jan–Jun 2020)
<img width="1172" height="797" alt="Screenshot 2026-12-19 174518" src="https://github.com/user-attachments/assets/320611c3-0f1f-423c-8179-7ee53ad39f08" />


## Tech Stack
- **BI & Visualization:** Power BI Desktop
- **Data Transformation & ETL:** Power Query
- **Analytics & Calculations:** DAX (`BaseMeasures` table)
- **Database & Verification:** MySQL
- **Data Modeling:** Star Schema (6 tables)

## Data Cleaning & Transformation
- Identified and removed duplicate currency records in MySQL and Power Query caused by a trailing carriage return (`\r`) in `INR`/`USD` values.
- Filtered out invalid transactions with sales amounts `<= 0`.
- Normalized multi-currency transactions into Indian Rupees (INR) for consistent reporting.
- Documented upstream data-quality issues, including `(Blank)` `product_code` records (`468.96M` overall; `64.83M` in Jan–Jun 2020) and the simplified fixed USD-to-INR conversion rate (`75`).

## Data Model
Structured as a **6-table star schema** in Power BI:
- **Fact table:** `sales transactions`
- **Dimension tables:** `sales customers`, `sales markets`, `sales products`, `sales date`
- **Measures table:** `BaseMeasures`

## Key Features
- Executive KPI cards for **Revenue** and **Sales Qty**
- Interactive **Year** and **Month** slicers for dynamic cross-filtering
- **Revenue by Market** and **Sales Qty by Market** horizontal bar charts
- **Top 5 Customers** and **Top 5 Products** ranked by revenue
- Monthly **Revenue Trend** line chart across the full date range
- Key Power BI figures cross-checked against MySQL aggregation queries (`sales_analysis_queries.sql`)

## Key Insights
- **Total Revenue (Overall):** **984.81M** INR across **2M** units sold
- **Jan–Jun 2020 Performance:** **142.22M** INR revenue across **350K** units, with a sharp drop in May–June 2020
- **Top Market:** **Delhi NCR** generated **519.51M** (~**52.8%** of total revenue) and **0.99M** units sold, followed by **Mumbai** (**150.08M**) and **Ahmedabad** (**132.31M**)
- **Top Customer:** **Electricalsara Stores** contributed **413.33M** (~**42.0%** of total revenue) overall and **65.64M** in Jan–Jun 2020
- **Data Quality Finding:** Missing (`(Blank)`) product codes account for **468.96M** in recorded revenue, which should be backfilled upstream in the source database

## Business Recommendations
- **Reduce geographic and customer concentration:** Over half of total revenue comes from **Delhi NCR** (~52.8%) and ~42% from **Electricalsara Stores**. Strengthening mid-tier markets (such as Mumbai, Ahmedabad, Bhopal, and Nagpur) lowers revenue risk.
- **Investigate the mid-2020 revenue drop:** Review demand, pricing, and fulfillment drivers behind the sharp decline between May and June 2020.
- **Fix upstream data pipelines:** Resolve duplicate currency formatting, zero-value transactions, and missing `product_code` entries inside MySQL, and replace the fixed conversion rate with a historical exchange-rate table.

## How to Use This Project
1. Download `sales_dataproject.pbix` from this repository.
2. Open it in **Power BI Desktop**.
3. If connecting to your local MySQL instance, update the data source settings under **Transform data → Data source settings**.

## Repository Structure
- `sales_dataproject.pbix` — Final Power BI dashboard file
- `sales_analysis_queries.sql` — Cleaned MySQL validation queries
- `Atliq sales data image/` — Dashboard screenshots
