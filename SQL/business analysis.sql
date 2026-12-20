USE retail_loss_prevention;

# Calculate total revenue

SELECT SUM(total_amount) AS Total_revenue
FROM transactions;

SELECT COUNT(*) as Total_transaction
from transactions;

SELECT AVG(total_amount) AS Average_transaction
FROM transactions;

SELECT SUM(quantity) AS total_quantity
FROM transaction_items;

SELECT
    YEAR(transaction_datetime) AS sales_year,
    MONTH(transaction_datetime) AS sales_month,
    SUM(total_amount) AS monthly_revenue
FROM transactions
GROUP BY
    YEAR(transaction_datetime),
    MONTH(transaction_datetime)
ORDER BY
    sales_year,
    sales_month;
    
SELECT 
	MONTH(transaction_datetime) AS sales_month,
    SUM(total_amount) AS monthly_revenue
FROM transactions
GROUP BY MONTH(transaction_datetime)
ORDER BY monthly_revenue DESC LIMIT 1;


SELECT s.store_name,
SUM(t.total_amount) AS store_revenue
FROM stores s
LEFT JOIN transactions t
	ON s.store_id = t.store_id
GROUP BY s.store_name;

SELECT s.store_id, s.store_name,
SUM(t.total_amount) AS store_revenue
FROM stores s
LEFT JOIN transactions t
	ON s.store_id = t.store_id
GROUP BY s.store_id, s.store_name
ORDER BY store_revenue DESC limit 1;


# Challenge 9 — Revenue by product
SELECT p.product_id, p.product_name, SUM(ti.line_total) AS total_Amount
FROM products p
Left join transaction_items ti
	ON p.product_id = ti.product_id
Group by p.product_id, p.product_name;




