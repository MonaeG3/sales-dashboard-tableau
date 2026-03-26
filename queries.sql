-- Total revenue by product
SELECT product_name, SUM(total_amount) AS total_sales
FROM orders
GROUP BY product_name
ORDER BY total_sales DESC;

-- Monthly sales trend
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month, SUM(total_amount) AS revenue
FROM orders
GROUP BY month
ORDER BY month;

-- Payment method distribution
SELECT payment_method, COUNT(*) AS total_transactions
FROM orders
GROUP BY payment_method;
