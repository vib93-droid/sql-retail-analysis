-- ============================================
-- SQL Retail Analysis
-- Dataset: retail_sales
-- Tool: PostgreSQL
-- ============================================

-- --- Q1: Total Sales by Date and Hour (excluding returns, HAVING > 25000) ---
SELECT
    DATE(timestamp_iso8601) AS sale_date,
    EXTRACT(HOUR FROM timestamp_iso8601) AS sale_hour,
    SUM(total_after_tax) AS total_sales
FROM retail_sales
WHERE is_return = FALSE
GROUP BY sale_date, sale_hour
HAVING SUM(total_after_tax) > 25000
ORDER BY sale_date, sale_hour;

-- --- Q2: Discount Percentage by Transaction (filtered > 50%) ---
SELECT
    transaction_id,
    sku,
    unit_price,
    line_discount,
    (line_discount / (unit_price * quantity)) * 100 AS discount_percent
FROM retail_sales
WHERE (line_discount / (unit_price * quantity)) > 0.5
ORDER BY discount_percent DESC;

-- --- Q3: Tax-Exempt Transactions (zero tax rate, excluding groceries, or exempt notes) ---
SELECT
    transaction_id,
    category,
    subcategory,
    tax_rate,
    notes
FROM retail_sales
WHERE
    (tax_rate = 0 AND LOWER(category) NOT LIKE '%grocery%')
    OR (LOWER(notes) LIKE '%exempt%');

-- --- Q4: Payment Discrepancy Detection (ABS difference > 0.5) ---
SELECT
    transaction_id,
    total_after_tax,
    (payment_amount_1 + COALESCE(payment_amount_2, 0)) AS total_payments,
    (payment_amount_1 + COALESCE(payment_amount_2, 0)) - total_after_tax AS difference
FROM retail_sales
WHERE ABS((payment_amount_1 + COALESCE(payment_amount_2, 0)) - total_after_tax) > 0.5;
