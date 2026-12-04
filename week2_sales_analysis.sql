Display all records
SELECT * FROM sales;

Display selected columns
SELECT order_id, customer_name, total_price
FROM sales;

Filter sales from Electronics category
SELECT *
FROM sales
WHERE category = 'Electronics';

Sort sales by highest price
SELECT *
FROM sales
ORDER BY total_price DESC;

Calculate total sales
SELECT SUM(total_price) AS total_sales
FROM sales;

Calculate average sales
SELECT AVG(total_price) AS average_sales
FROM sales;

-- 7. Count total orders
SELECT COUNT(*) AS total_orders
FROM sales;

Find category-wise sales
SELECT category, SUM(total_price) AS category_sales
FROM sales
GROUP BY category;

Find top customers
SELECT customer_name, SUM(total_price) AS total_sales
FROM sales
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;

Calculate average order value
SELECT AVG(total_price) AS average_order_value
FROM sales;

JOIN sales and regions tables
SELECT s.order_id, s.customer_name,
       s.region, r.manager_name
FROM sales s
INNER JOIN regions r
ON s.region = r.region;

Subquery: Find orders above average sales
SELECT *
FROM sales
WHERE total_price > (
    SELECT AVG(total_price)
    FROM sales
);

CASE statement: Classify orders by quantity
SELECT order_id, customer_name, quantity,
CASE
    WHEN quantity >= 7 THEN 'High Quantity'
    WHEN quantity >= 4 THEN 'Medium Quantity'
    ELSE 'Low Quantity'
END AS order_category
FROM sales;
