# Bank Transaction Analysis 

## Project Overview
A SQL project that analyzes bank customer transactions using PostgreSQL.
It covers customer spending patterns, monthly trends and category wise
analysis using real world banking scenarios.

## Tech Stack
- **Database:** PostgreSQL
- **Tool:** pgAdmin 4
- **Language:** SQL
- **Dependencies:** See `requirements.txt`

## Project Structure
```
├── src/
│   ├── create_tables.sql     # Table creation scripts
│   ├── insert_data.sql       # Sample data insertion
│   └── analysis_queries.sql  # Analysis queries
├── README.md                  # Project documentation
├── requirements.txt           # Project dependencies
└── LICENSE
```

## Database Schema

### Customers Table
| Column | Type | Description |
|--------|------|-------------|
| customer_id | SERIAL | Primary Key |
| customer_name | VARCHAR | Customer full name |
| email | VARCHAR | Customer email |
| city | VARCHAR | Customer city |
| account_type | VARCHAR | Savings or Current |

### Transactions Table
| Column | Type | Description |
|--------|------|-------------|
| transaction_id | SERIAL | Primary Key |
| customer_id | INT | Foreign Key |
| transaction_date | DATE | Date of transaction |
| amount | DECIMAL | Transaction amount |
| transaction_type | VARCHAR | Credit or Debit |
| category | VARCHAR | Salary, Shopping, Food etc |
| status | VARCHAR | Transaction status |

## Analysis Performed
1. View all customers and their transactions
2. Total credits and debits per customer
3. Monthly transaction summary
4. Top spending categories
5. Customer spending rank using window functions
6. Running total of transactions by date

## Key Insights
- Shopping and Food are the top spending categories
- Business account holders have higher transaction volumes
- Mumbai has the highest number of active customers

## How to Run
1. Install PostgreSQL and pgAdmin 4
2. Create a database called `bank_transactions`
3. Run `src/create_tables.sql` to create the tables
4. Run `src/insert_data.sql` to load sample data
5. Run `src/analysis_queries.sql` to see the analysis