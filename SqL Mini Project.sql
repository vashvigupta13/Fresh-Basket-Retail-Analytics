-- Q1: Create schema
CREATE SCHEMA IF NOT EXISTS freshbasket;

-- Create sales table
CREATE TABLE IF NOT EXISTS freshbasket.sales (
    order_id INTEGER PRIMARY KEY,
    order_date DATE NOT NULL,
    customer_name VARCHAR(100) NOT NULL,
    customer_phone VARCHAR(15),
    city VARCHAR(100),
    zone VARCHAR(20),
    product_name VARCHAR(150) NOT NULL,
    category VARCHAR(100),
    quantity INTEGER,
    unit_price NUMERIC(12,2),
    discount_pct NUMERIC(5,2) DEFAULT 0,
    payment_mode VARCHAR(50),
    delivery_date DATE
);

-- Q2: Display the first 10 rows
SELECT *
FROM freshbasket.sales
ORDER BY order_id
LIMIT 10;

-- Q3: Insert five new orders (9001 to 9005)

INSERT INTO freshbasket.sales
(order_id, order_date, customer_name, customer_phone, city,
 zone, product_name, category, quantity, unit_price,
 discount_pct, payment_mode, delivery_date)
VALUES
(9001, '2026-10-01', 'Aarav Sharma', '9876543210', 'Delhi',
 'North', 'Rice Bag', 'Groceries', 5, 1200, 5, 'UPI', '2026-10-03'),

(9002, '2026-10-02', 'Sneha Verma', '9876543211', 'Mumbai',
 'West', 'Mixer Grinder', 'Home Essentials', 2, 2500, 10, 'Card', NULL),

(9003, '2026-10-03', 'Rohan Gupta', '9876543212', 'Bengaluru',
 'South', 'Headphones', 'Electronics', 4, 1500, 0, 'UPI', '2026-10-05'),

(9005, '2026-10-05', 'Karan Mehta', '9876543214', 'Lucknow',
 'North', 'Bedsheet', 'Home Essentials', 3, 800, 5, 'Cash', NULL);

-- Insert order 9004 separately, omitting discount_pct
INSERT INTO freshbasket.sales
(order_id, order_date, customer_name, customer_phone, city,
 zone, product_name, category, quantity, unit_price,
 payment_mode, delivery_date)
VALUES
(9004, '2026-10-04', 'Simran Kapoor', '9876543213', 'Kolkata',
 'East', 'Cooking Oil', 'Groceries', 6, 200, 'Card', '2026-10-06');

-- Display only these five orders
SELECT *
FROM freshbasket.sales
WHERE order_id BETWEEN 9001 AND 9005
ORDER BY order_id;-- Q5: Filter orders by date, city, quantity, and payment mode

SELECT
    order_id,
    customer_name AS "Customer",
    city,
    product_name
FROM freshbasket.sales
WHERE order_date BETWEEN DATE '2026-07-01' AND DATE '2026-09-30'
  AND city IN ('Delhi', 'Mumbai', 'Bengaluru')
  AND quantity >= 5
  AND payment_mode IN ('UPI', 'Card')
ORDER BY order_date;

-- Q4(a): Unique product categories
SELECT DISTINCT category
FROM freshbasket.sales
ORDER BY category;

-- Q4(b): Unique sales zones
SELECT DISTINCT zone
FROM freshbasket.sales
ORDER BY zone;

-- Q5: Filter orders by date, city, quantity, and payment mode

SELECT
    order_id,
    customer_name AS "Customer",
    city,
    product_name
FROM freshbasket.sales
WHERE order_date BETWEEN DATE '2026-07-01' AND DATE '2026-09-30'
  AND city IN ('Delhi', 'Mumbai', 'Bengaluru')
  AND quantity >= 5
  AND payment_mode IN ('UPI', 'Card')
ORDER BY order_date;

-- Q6: Orders beginning with S and not yet delivered

SELECT *
FROM freshbasket.sales
WHERE customer_name ILIKE 'S%'
  AND delivery_date IS NULL
ORDER BY order_id;

-- Q7(a): Display ranks 11 to 20 by unit price

SELECT *
FROM freshbasket.sales
WHERE unit_price IS NOT NULL
ORDER BY unit_price DESC, order_id
OFFSET 10
LIMIT 10;

-- Q7(b): Display five earliest orders

SELECT *
FROM freshbasket.sales
ORDER BY order_date ASC, order_id ASC
LIMIT 5;

-- Q8: Find orders with missing quantity, price, discount, or payment mode

SELECT *
FROM freshbasket.sales
WHERE quantity IS NULL
   OR unit_price IS NULL
   OR discount_pct IS NULL
   OR payment_mode IS NULL
   OR TRIM(payment_mode) = ''
ORDER BY order_id;

-- Q9: Create the cleaned sales table

DROP TABLE IF EXISTS freshbasket.sales_clean;

CREATE TABLE freshbasket.sales_clean AS
SELECT
    order_id,
    order_date,
    INITCAP(TRIM(customer_name)) AS customer_name,
    NULLIF(TRIM(customer_phone), '') AS customer_phone,
    INITCAP(TRIM(city)) AS city,
    INITCAP(TRIM(zone)) AS zone,
    TRIM(product_name) AS product_name,
    INITCAP(TRIM(category)) AS category,
    COALESCE(quantity, 1) AS quantity,
    unit_price,
    COALESCE(discount_pct, 0) AS discount_pct,
    CASE
        WHEN payment_mode IS NULL OR TRIM(payment_mode) = ''
            THEN 'Not Recorded'
        ELSE UPPER(TRIM(payment_mode))
    END AS payment_mode,
    delivery_date
FROM freshbasket.sales
WHERE unit_price IS NOT NULL;-- Q11: Calculate net order value with three rounding methods

SELECT
    order_id,
    customer_name,
    ROUND(
        (quantity * unit_price * (1 - discount_pct / 100.0))::NUMERIC,
        2
    ) AS net_value_rounded_2dp,

    CEIL(
        quantity * unit_price * (1 - discount_pct / 100.0)
    ) AS net_value_rounded_up,

    FLOOR(
        quantity * unit_price * (1 - discount_pct / 100.0)
    ) AS net_value_rounded_down

FROM freshbasket.sales_clean
ORDER BY order_id;

-- Q10: Display masked phone numbers

SELECT
    order_id,
    customer_name,
    CASE
        WHEN customer_phone IS NULL
             OR TRIM(customer_phone) = ''
            THEN 'Not Provided'
        ELSE
            REPEAT('X', GREATEST(LENGTH(TRIM(customer_phone)) - 4, 0))
            || RIGHT(TRIM(customer_phone), 4)
    END AS masked_phone
FROM freshbasket.sales_clean
ORDER BY order_id;

-- Q11: Calculate net order value with three rounding methods

SELECT
    order_id,
    customer_name,
    ROUND(
        (quantity * unit_price * (1 - discount_pct / 100.0))::NUMERIC,
        2
    ) AS net_value_rounded_2dp,

    CEIL(
        quantity * unit_price * (1 - discount_pct / 100.0)
    ) AS net_value_rounded_up,

    FLOOR(
        quantity * unit_price * (1 - discount_pct / 100.0)
    ) AS net_value_rounded_down

FROM freshbasket.sales_clean
ORDER BY order_id;

-- Q12: Q3 2026 orders classified by net order value

SELECT
    order_id,
    category,
    ROUND(
        (quantity * unit_price * (1 - discount_pct / 100.0))::NUMERIC,
        2
    ) AS net_order_value,

    CASE
        WHEN quantity * unit_price * (1 - discount_pct / 100.0) >= 10000
            THEN 'Platinum'
        WHEN quantity * unit_price * (1 - discount_pct / 100.0) >= 5000
            THEN 'Gold'
        WHEN quantity * unit_price * (1 - discount_pct / 100.0) >= 2000
            THEN 'Silver'
        ELSE 'Standard'
    END AS discount_tier

FROM freshbasket.sales_clean
WHERE order_date >= DATE '2026-07-01'
  AND order_date < DATE '2026-10-01'
ORDER BY net_order_value DESC;

-- Q13(a): Delivery performance report

SELECT
    order_id,
    order_date,
    delivery_date,

    CASE
        WHEN delivery_date IS NOT NULL
            THEN delivery_date - order_date
        ELSE NULL
    END AS days_to_deliver,

    CASE
        WHEN delivery_date IS NULL
            THEN 'Pending'
        WHEN delivery_date - order_date <= 3
            THEN 'On Time'
        WHEN delivery_date - order_date BETWEEN 4 AND 6
            THEN 'Delayed'
        ELSE 'Severely Delayed'
    END AS delivery_status

FROM freshbasket.sales_clean
ORDER BY order_id;

-- Q13(b): Five oldest pending orders

SELECT
    order_id,
    customer_name,
    order_date,
    CURRENT_DATE - order_date AS days_waiting
FROM freshbasket.sales_clean
WHERE delivery_date IS NULL
ORDER BY order_date ASC, order_id ASC
LIMIT 5;

-- Q14: Priority follow-up list for Operations

SELECT
    order_id,
    UPPER(customer_name) AS customer_name,
    city,

    CASE
        WHEN customer_phone IS NULL
             OR TRIM(customer_phone) = ''
            THEN 'Not Provided'
        ELSE
            REPEAT('X', GREATEST(LENGTH(TRIM(customer_phone)) - 4, 0))
            || RIGHT(TRIM(customer_phone), 4)
    END AS masked_phone,

    ROUND(
        (quantity * unit_price * (1 - discount_pct / 100.0))::NUMERIC,
        2
    ) AS net_order_value,

    CASE
        WHEN delivery_date IS NULL
            THEN 'Pending'
        WHEN delivery_date - order_date <= 3
            THEN 'On Time'
        WHEN delivery_date - order_date BETWEEN 4 AND 6
            THEN 'Delayed'
        ELSE 'Severely Delayed'
    END AS delivery_status

FROM freshbasket.sales_clean

WHERE zone IN ('East', 'South')
  AND order_date >= DATE '2026-07-01'
  AND order_date < DATE '2026-10-01'

  AND quantity * unit_price * (1 - discount_pct / 100.0) >= 5000

  AND (
      delivery_date IS NULL
      OR delivery_date - order_date > 6
  )

ORDER BY net_order_value DESC
LIMIT 10;
