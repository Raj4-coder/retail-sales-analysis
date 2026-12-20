# Retail Sales Analysis (SQL)

## Project Overview
This project analyses retail sales data using MySQL to assess data quality and identify business insights.

The project covers data validation, sales performance, customer behaviour, product performance, store performance and refund analysis.

## Dataset
The dataset contains six tables:

- Customers
- Stores
- Products
- Transactions
- Transaction Items
- Refunds

## Tools Used
- MySQL
- MySQL Workbench
- SQL

## Project Structure
```text
retail-sales-analysis/
├── data/
│   ├── customers.csv
│   ├── stores.csv
│   ├── products.csv
│   ├── transactions.csv
│   ├── transaction_items.csv
│   └── refunds.csv
├── sql/
│   ├── 01_data_quality_checks.sql
│   └── 02_business_analysis.sql
└── README.md
```

## Analysis Performed

### 1. Data Quality Assessment
- Checked primary key uniqueness.
- Checked missing values.
- Validated foreign key relationships.
- Checked transaction item calculations.
- Reviewed refund data for inconsistencies.

### 2. Business Analysis
- Analysed total revenue and sales performance.
- Calculated average transaction value.
- Identified top-performing products and categories.
- Compared store performance.
- Analysed customer purchasing behaviour.
- Examined refund patterns.
- Investigated monthly sales trends.

## Objective
To demonstrate practical SQL skills and the ability to use data to answer business questions and support decision-making.

## Results
- Total transactions analysed: 20,000
- Total customers: 2,500
- Total transaction items: 50,107
- Total refunds: 2,361
- Data quality checks: primary key duplicates, missing values and unmatched foreign keys all returned 0.
