# Amazon Sales 2025 — SQL Data Cleaning & Business Analysis

An end-to-end SQL project on a 15,000-row Amazon India sales dataset (Jan–Dec 2025), covering data cleaning, quality checks, and business analysis across sales, customers, product categories, states, payment methods, and customer reviews.

## Project Overview

This project simulates a retail analytics workflow for an e-commerce business operating across India. Using T-SQL, the raw transactional dataset is first audited and cleaned (nulls, blanks, duplicates, outliers), then queried to answer a series of business questions — from top-performing states and categories to payment-method trends and review-rating patterns by region.

**Goal:** Demonstrate SQL proficiency in data cleaning and exploratory business analysis, and translate query output into decision-ready insights for a retail/e-commerce stakeholder.

## Dataset

| Field | Description |
|---|---|
| `Order_ID` | Unique order identifier |
| `Date` | Order date (2025) |
| `Customer_ID` | Unique customer identifier |
| `Product_Category` | Electronics, Beauty, Books, Clothing, Home & Kitchen |
| `Product_Name` | Item purchased |
| `Quantity` | Units purchased |
| `Unit_Price_INR` | Price per unit (INR) |
| `Total_Sales_INR` | Order value (INR) |
| `Payment_Method` | Credit Card, Debit Card, UPI, Cash on Delivery |
| `Delivery_Status` | Delivered, Pending, Returned |
| `Review_Rating` | 1–5 star rating |
| `Review_Text` | Short review comment |
| `State` | Indian state |
| `Country` | India |

**Size:** 15,000 rows · 14 columns · 28 states · 5 product categories

## Tools & Skills Used

- **SQL (T-SQL)** — data cleaning, aggregation, window functions (`ROW_NUMBER`, `PARTITION BY`), CTEs, CASE-based pivoting
- Data quality auditing: null/blank checks, duplicate detection, outlier review, whitespace trimming

## Repository Structure

```
amazon-sales-2025-sql-analysis/
│
├── README.md                              # Project overview (this file)
├── amazon_sales_2025.sql                  # Full SQL script: cleaning + analysis queries
├── amazon_sales_2025_INR.csv              # Raw dataset
├── Amazon_Sales_2025_Business_Analysis.docx  # Business problems, findings & decision recommendations
└── LICENSE
```

## Approach

### 1. Data Cleaning & Quality Checks
- Checked all 14 columns for `NULL` and blank (`' '`) values
- Checked `Quantity`, `Unit_Price_INR`, and `Total_Sales_INR` for negative values
- Reviewed distinct values in categorical fields (`Product_Category`, `Delivery_Status`, `Payment_Method`, `Review_Rating`, `Country`) to catch inconsistent labels
- Checked `Order_ID` for duplicates (primary key integrity)
- Trimmed whitespace from `Review_Text` and `Product_Name`
- Reviewed top/bottom 10 values of `Unit_Price_INR` and `Total_Sales_INR` for outliers

### 2. Business Analysis
- Total sales, total units sold, and total unique customers
- Top 10 and bottom 10 states by total sales
- Sales and units sold by product category
- Review-rating breakdown (1–5 stars) by product category
- Total sales by payment method
- Most common review rating by state (per rating tier, using `ROW_NUMBER() OVER (PARTITION BY ...)`)
- Customer count vs. five-star review count by state
- Product count, units sold, and sales value by category

Full query logic is documented in [`amazon_sales_2025.sql`](./amazon_sales_2025.sql). Business framing, results, and recommendations for each question are in [`Amazon_Sales_2025_Business_Analysis.docx`](./Amazon_Sales_2025_Business_Analysis.docx).

## Key Highlights

- **Total sales:** ₹111.8 crore across 15,000 orders and 7,259 unique customers
- **Product categories** are near-evenly split in both revenue and units sold (₹21.7–22.7 crore each), so category mix is not the main lever for revenue growth in this dataset
- **Payment methods** are similarly balanced, with Credit Card and Cash on Delivery marginally ahead of Debit Card and UPI
- **~32.5%** of all orders are in `Returned` status — the largest single quality/operations flag in the dataset

*(See the business analysis document for the full breakdown, state-level detail, and recommendations.)*

## About Me

Business analytics enthusiast with a background in Management Studies, interested in retail analytics, finance, and marketing strategy. Connect with me on [LinkedIn](#).

## License

This project is licensed under the MIT License — see [LICENSE](./LICENSE) for details. The dataset is a simulated/synthetic dataset used for portfolio and educational purposes.
