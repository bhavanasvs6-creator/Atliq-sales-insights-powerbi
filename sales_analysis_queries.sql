-- ==========================================
-- AtliQ Hardware Sales Insights - SQL Queries
-- ==========================================

-- 1. Show all customer records
SELECT * FROM customers;

-- 2. Show total number of customers
SELECT COUNT(*) AS total_customers FROM customers;

-- 3. Show transactions for Chennai market (Mark001)
SELECT * FROM transactions
WHERE market_code = 'Mark001';

-- 4. Show distinct product codes sold in Chennai
SELECT DISTINCT product_code FROM transactions
WHERE market_code = 'Mark001';

-- 5. Show transactions where currency is USD
SELECT * FROM transactions
WHERE currency IN ('USD', 'USD\r');

-- 6. Show transactions in 2020 joined with date table
SELECT t.*, d.*
FROM transactions t
INNER JOIN date d ON t.order_date = d.date
WHERE d.year = 2020;

-- 7. Total revenue in 2020 (excluding duplicate currency rows)
SELECT SUM(t.sales_amount) AS total_revenue_2020
FROM transactions t
INNER JOIN date d ON t.order_date = d.date
WHERE d.year = 2020
  AND t.currency IN ('INR\r', 'USD\r');

-- 8. Total revenue in January 2020
SELECT SUM(t.sales_amount) AS jan_2020_revenue
FROM transactions t
INNER JOIN date d ON t.order_date = d.date
WHERE d.year = 2020
  AND d.month_name = 'January'
  AND t.currency IN ('INR\r', 'USD\r');

-- 9. Total revenue in Chennai (Mark001) in 2020
SELECT SUM(t.sales_amount) AS chennai_2020_revenue
FROM transactions t
INNER JOIN date d ON t.order_date = d.date
WHERE d.year = 2020
  AND t.market_code = 'Mark001'
  AND t.currency IN ('INR\r', 'USD\r');
