-- =============================================
-- Bank Transaction Analysis
-- Script: Insert Sample Data
-- Author: Chandra Kumar
-- Date: 20-02-2026
-- =============================================

-- Insert customers
INSERT INTO customers (customer_name, email, city, account_type) VALUES
('Rahul Sharma', 'rahul@email.com', 'Mumbai', 'Savings'),
('Priya Patel', 'priya@email.com', 'Delhi', 'Current'),
('Amit Singh', 'amit@email.com', 'Bangalore', 'Savings'),
('Sneha Reddy', 'sneha@email.com', 'Hyderabad', 'Current'),
('Vikram Mehta', 'vikram@email.com', 'Chennai', 'Savings'),
('Ananya Gupta', 'ananya@email.com', 'Pune', 'Savings'),
('Rohit Kumar', 'rohit@email.com', 'Mumbai', 'Current'),
('Deepa Nair', 'deepa@email.com', 'Bangalore', 'Savings'),
('Karan Shah', 'karan@email.com', 'Delhi', 'Current'),
('Meera Joshi', 'meera@email.com', 'Mumbai', 'Savings');

-- Insert transactions
INSERT INTO transactions (customer_id, transaction_date, amount