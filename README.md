# FreshBasket – Sales Data Analysis Using SQL

## Project Overview
This project focuses on analysing sales and order management data for a fictional retail business, FreshBasket, using PostgreSQL.

The project demonstrates how SQL can be used to manage sales records, clean data, calculate order values, analyse delivery performance and generate useful business insights for operational decision-making.

## Objectives
- Create and manage sales database tables.
- Retrieve and filter sales records using SQL queries.
- Identify missing values and maintain data quality.
- Clean and standardise customer and product information.
- Calculate net order values after discounts.
- Analyse customer orders and delivery performance.
- Generate priority follow-up lists for the operations team.

## Tools & Technologies
- Database: PostgreSQL
- Language: SQL
- Platform: pgAdmin 4

## Key SQL Concepts Used

### 1. Database and Table Creation
- Created a schema named `freshbasket`.
- Designed a sales table with customer, product, order, payment and delivery details.
- Inserted sample sales records.

### 2. Data Retrieval and Filtering
- SELECT and DISTINCT
- WHERE and ORDER BY
- BETWEEN and IN
- LIMIT and OFFSET
- ILIKE for pattern matching

### 3. Data Cleaning
- Identified missing and null values.
- Used TRIM() and INITCAP() to standardise text.
- Used COALESCE() to handle missing values.
- Used NULLIF() to manage blank values.
- Created a cleaned sales table named `sales_clean`.

### 4. Sales Analysis
- Calculated net order values after discounts.
- Applied ROUND(), CEIL() and FLOOR() for numerical calculations.
- Classified orders into Platinum, Gold, Silver and Standard categories.
- Analysed sales orders based on date and product category.

### 5. Customer Data Privacy
- Used SQL string functions to mask customer phone numbers.
- Displayed only the last four digits of phone numbers.

### 6. Delivery Performance Analysis
- Calculated the number of days taken to deliver orders.
- Classified deliveries as On Time, Delayed, Severely Delayed or Pending.
- Identified the oldest pending orders.

### 7. Operational Reporting
- Generated a priority follow-up list for the operations team.
- Filtered high-value orders from East and South zones.
- Identified pending and severely delayed orders requiring attention.

## Business Applications
This project demonstrates how SQL can support:
- Sales performance monitoring.
- Customer data management.
- Data quality improvement.
- Revenue and order value analysis.
- Delivery tracking and operational efficiency.
- Better decision-making through structured data.

## Project Files

```text
FreshBasket-SQL-Project/
│
├── README.md
└── SQL Mini Project.sql
```

## How to Run the Project

1. Install PostgreSQL and open pgAdmin 4.
2. Create or connect to a PostgreSQL database.
3. Open the SQL file in the Query Tool.
4. Execute the queries in the sequence provided.
5. Review the output of each query.

**Note:** The script creates the schema and sales table and inserts five sample orders. For analysis of a larger sales dataset, load the relevant sales records before executing the analytical queries.

## Conclusion
Through this project, I gained practical experience in PostgreSQL and learned how SQL queries can transform raw sales records into meaningful business information. It strengthened my understanding of data cleaning, data manipulation, analytical queries and operational reporting.

## Author
**Vashvi Gupta**  
MBA – Business Analytics  
IILM University, Greater Noida
