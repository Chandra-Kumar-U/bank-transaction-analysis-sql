-- =============================================
-- Bank Transaction Analysis
-- Script: Analysis Queries
-- Author: Chandra Kumar
-- Date: 20-02-2026
-- =============================================

-- 1. View all customers and their transactions
SELECT 
    c.customer_name,
    c.city,
    c.account_type,
    t.transaction_date,
    t.amount,
    t.transaction_type,
    t.category
FROM customers c
JOIN transactions t ON c.customer_id = t.customer_id
ORDER BY t.transaction_date;

-- 2. Total transaction amount per customer
SELECT 
    c.customer_name,
    c.city,
    COUNT(t.transaction_id) AS total_transactions,
    SUM(t.amount) AS total_amount,
    SUM(CASE WHEN t.transaction_type = 'Credit' THEN t.amount ELSE 0 END) AS total_credits,
    SUM(CASE WHEN t.transaction_type = 'Debit' THEN t.amount ELSE 0 END) AS total_debits
FROM customers c
JOIN transactions t ON c.customer_id = t.customer_id
GROUP BY c.customer_name, c.city
ORDER BY total_amount DESC;

-- 3. Monthly transaction summary
SELECT 
    TO_CHAR(transaction_date, 'YYYY-MM') AS month,
    COUNT(transaction_id) AS total_transactions,
    SUM(amount) AS total_amount,
    SUM(CASE WHEN transaction_type = 'Credit' THEN amount ELSE 0 END) AS total_credits,
    SUM(CASE WHEN transaction_type = 'Debit' THEN amount ELSE 0 END) AS total_debits
FROM transactions
GROUP BY TO_CHAR(transaction_date, 'YYYY-MM')
ORDER BY month;

-- 4. Top spending category
SELECT 
    category,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM transactions
WHERE transaction_type = 'Debit'
GROUP BY category
ORDER BY total_amount DESC;

-- 5. Rank customers by total spending using window function
SELECT 
    c.customer_name,
    c.city,
    SUM(t.amount) AS total_amount,
    RANK() OVER (ORDER BY SUM(t.amount) DESC) AS spending_rank
FROM customers c
JOIN transactions t ON c.customer_