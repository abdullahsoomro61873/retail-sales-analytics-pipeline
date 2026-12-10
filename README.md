
# Retail Sales Analytics Pipeline

An end-to-end Data Engineering and Business Intelligence project that extracts retail transactions from multiple data sources, transforms and loads them into Google BigQuery, and visualizes business performance using Microsoft Power BI.

## Project Overview

This project demonstrates a complete ETL (Extract, Transform, Load) pipeline that integrates retail sales data from three different sources into a centralized data warehouse for business analytics.

## Project Objectives

- Extract data from multiple heterogeneous sources.
- Clean, transform and standardize transaction data.
- Convert monetary values into a common currency (PKR).
- Build a centralized cloud data warehouse.
- Generate daily sales summaries using SQL.
- Develop an interactive business intelligence dashboard.

## Technologies Used

| Technology | Purpose |
|---|---|
| Python | ETL pipeline development |
| Pandas | Data cleaning and transformation |
| REST API | Online platform data extraction |
| CSV | Physical store data source |
| Neon PostgreSQL | Website transaction database |
| SQLAlchemy | Database connectivity |
| Google Colab | Python development environment |
| Google BigQuery | Cloud data warehousing |
| SQL | Data aggregation and analysis |
| Microsoft Power BI | Data visualization |
| DAX | Business KPI calculations |
| GitHub | Version control and documentation |

## Project Architecture

```mermaid
flowchart TD
    A[REST API] --> D[Google Colab]
    B[CSV File] --> D
    C[Neon PostgreSQL] --> D
    D --> E[Data Cleaning and Transformation]
    E --> F[Currency Conversion]
    F --> G[Combined Dataset]
    G --> H[Google BigQuery]
    H --> I[Transactions Table]
    I --> J[Daily Sales Summary]
    I --> K[Power BI Dashboard]
    J --> K
    K --> L[Business Insights]
```

## Data Sources

| Source | Sales Channel | Original Currency |
|---|---|---|
| REST API | Online Platform | USD |
| CSV File | Physical Store | PKR |
| Neon PostgreSQL | Website | USD |

## Phase 1: ETL Pipeline

### Extract

- Retrieved transaction data from a REST API.
- Loaded physical store transactions from a CSV file.
- Connected to Neon PostgreSQL.
- Joined transactions and products tables using SQL.

### Transform

- Standardized column names.
- Checked missing values and duplicate records.
- Standardized data types.
- Added sales channel and currency columns.
- Converted USD amounts into PKR using a fixed exchange rate of 280.
- Combined all three datasets using Pandas.

### Load

- Exported the cleaned dataset into CSV format.
- Prepared the final dataset for Google BigQuery.

## Final Dataset

- Total records: 850
- Total columns: 8
- Analysis period: January to March 2026

| Column | Description |
|---|---|
| transaction_id | Transaction identifier |
| transaction_date | Date of transaction |
| model_name | Mobile phone model |
| quantity | Number of units sold |
| amount | Original transaction amount |
| sales_channel | Source of sale |
| currency | Original currency |
| amount_pkr | Standardized amount in PKR |

## Phase 2: Google BigQuery

- Established a connection between Google Colab and BigQuery.
- Created the retail_analytics dataset.
- Defined the transaction table schema.
- Uploaded transactions using a CSV stream.
- Verified uploaded records.
- Generated daily sales summaries using SQL.

### BigQuery Tables

| Table | Description |
|---|---|
| transactions | Individual retail transaction records |
| daily_sales_summary | Aggregated daily sales metrics |

### Daily Sales Metrics

- Total units sold
- Total transactions
- Total revenue in PKR
- Average transaction value in PKR

## Phase 3: Power BI Dashboard

- Connected Power BI to Google BigQuery.
- Imported transaction and daily sales summary tables.
- Created DAX measures for business KPIs.
- Developed interactive charts and slicers.

### Dashboard Features

- Total Revenue
- Total Units Sold
- Total Transactions
- Average Transaction Value
- Daily Revenue Trend
- Revenue by Product
- Revenue by Sales Channel
- Interactive Date and Sales Channel Filters

## Dashboard Preview

![Retail Sales Analytics Dashboard](dashboard/Dashboard.png)

## Key Performance Indicators

| Metric | Result |
|---|---:|
| Total Revenue | PKR 219.55 Million |
| Total Units Sold | Approximately 1,000 |
| Total Transactions | 850 |
| Average Transaction | PKR 258,290 |

## Sales Channel Performance

| Sales Channel | Revenue | Contribution |
|---|---:|---:|
| Website | PKR 129.13M | 58.82% |
| Physical Store | PKR 52.19M | 23.77% |
| Online Platform | PKR 38.22M | 17.41% |

Values are rounded as displayed in Power BI.

## Key Business Insights

- Website sales generated the largest revenue contribution.
- Samsung Galaxy S25 was the leading product in the displayed revenue ranking.
- Online platform sales contributed the lowest revenue.
- Daily sales revenue fluctuated throughout the analysis period.
- The dashboard enables interactive analysis of sales performance.

## Repository Structure

```text
retail-sales-analytics-pipeline/
│
├── dashboard/
│   ├── Dashboard.png
│   ├── README.md
│   └── Retail_Sales_Analytics.pbix
│
├── data/
│   ├── README.md
│   └── final_retail_transactions.csv
│
├── sql/
│   └── daily_sales_summary.sql
│
├── .gitignore
├── README.md
├── Retail_Transactions_ETL.ipynb
└── requirements.txt
```

## Installation and Setup

Install the required Python libraries:

```bash
pip install -r requirements.txt
```

1. Open Retail_Transactions_ETL.ipynb in Google Colab.
2. Configure the Neon PostgreSQL connection using Colab Secrets.
3. Authenticate with Google Cloud.
4. Configure your own BigQuery project ID and permissions.
5. Execute the ETL pipeline.
6. Upload the processed data to BigQuery.
7. Execute the daily sales aggregation query.
8. Open the Power BI report and configure the BigQuery connection.

Access to the original data sources is required to reproduce the complete pipeline.

## Security

Database credentials and authentication tokens must be stored securely and must not be hardcoded or committed to GitHub.

## Skills Demonstrated

- Data Engineering
- ETL Pipeline Development
- Python Programming
- REST API Integration
- PostgreSQL
- SQL Joins and Aggregations
- Data Cleaning and Transformation
- Cloud Data Warehousing
- Google BigQuery
- Power BI
- DAX
- Business Intelligence
- Data Visualization

## Conclusion

This project demonstrates how raw retail transactions from multiple data sources can be transformed into structured, analytical data through an end-to-end ETL pipeline.

Google BigQuery provides centralized data storage and aggregation, while Power BI converts processed data into meaningful business insights that support data-driven decision-making.
