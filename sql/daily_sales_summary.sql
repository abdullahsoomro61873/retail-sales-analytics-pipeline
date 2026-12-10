-- Generate Daily Sales Summary
-- Google BigQuery

CREATE OR REPLACE TABLE
    `YOUR_PROJECT_ID.retail_analytics.daily_sales_summary` AS

SELECT
    transaction_date,
    SUM(quantity) AS total_units_sold,
    COUNT(*) AS total_transactions,
    ROUND(SUM(amount_pkr), 2) AS total_revenue_pkr,
    ROUND(AVG(amount_pkr), 2) AS average_transactions_pkr

FROM `YOUR_PROJECT_ID.retail_analytics.transactions`

GROUP BY transaction_date;
