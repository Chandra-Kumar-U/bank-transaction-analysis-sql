-- =============================================
-- Bank Transaction Analysis
-- Script: Create Tables
-- Author: Chandra Kumar
-- Date: 20-02-2026
-- =============================================

-- Create customers table
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50),
    account_type VARCHAR(20)
);

-- Create transactions table
CREATE TABLE transactions (
    transaction_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    transaction_date DATE,
    amount DECIMAL(10,2),
    transaction_type VARCHAR(20),
    category VARCHAR(50),
    status VARCHAR(20)
);