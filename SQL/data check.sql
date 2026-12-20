USE retail_loss_prevention;


select * FROM
customers;

describe customers; 

ALTER TABLE  customers
MODIFY column signup_date DATE,
MODIFY COLUMN loyalty_tier VARCHAR(15),
MODIFY COLUMN home_borough VARCHAR(20),

ADD PRIMARY KEY(customer_id);

DESCRIBE PRODUCTS;

ALTER TABLE products
MODIFY COLUMN product_name VARCHAR(20),
MODIFY COLUMN category VARCHAR(20),

ADD PRIMARY KEY(product_id);


DESCRIBE stores;

ALTER TABLE stores
MODIFY column store_name VARCHAR(50),
MODIFY COLUMN borough VARCHAR(30),
MODIFY COLUMN store_format VARCHAR(20),
MODIFY COLUMN opened_date DATE,

ADD PRIMARY KEY(store_id);


ALTER TABLE transactions
MODIFY COLUMN transaction_datetime DATETIME,
MODIFY COLUMN payment_method VARCHAR(15), 
MODIFY COLUMN transaction_status VARCHAR(20),

ADD PRIMARY KEY (transaction_id),

ADD FOREIGN KEY (store_id)
REFERENCES stores(store_id),

ADD FOREIGN KEY (customer_id)
REFERENCES customers(customer_id)
;

DESCRIBE transaction_items;

ALTER TABLE transaction_items
ADD PRIMARY KEY (item_id),

ADD FOREIGN KEY (TRANSACTION_ID)
REFERENCES transactions(transaction_id),

ADD FOREIGN KEY (product_id)
REFERENCES products(product_id)
;

ALTER TABLE refunds
MODIFY COLUMN refund_datetime DATETIME,

ADD PRIMARY KEY (refund_id),

ADD FOREIGN KEY (transaction_id)
REFERENCES transactions(transaction_id)
;

SELECT 'customers' AS table_name, COUNT(*) AS total_rows FROM customers
UNION ALL
SELECT 'stores', COUNT(*) FROM stores
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'transactions', COUNT(*) FROM transactions
UNION ALL
SELECT 'transaction_items', COUNT(*) FROM transaction_items
UNION ALL
SELECT 'refunds', COUNT(*) FROM refunds;

SELECT customer_id, COUNT(*) as dulpicate FROM customers
GROUP BY customer_id
HAVING COUNT(*)>1;

SELECT 'customers' AS table_name, customer_id AS primary_key, COUNT(*) AS occurrences
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1

UNION ALL

SELECT 'stores', store_id, COUNT(*)
FROM stores
GROUP BY store_id
HAVING COUNT(*) > 1

UNION ALL

SELECT 'products', product_id, COUNT(*)
FROM products
GROUP BY product_id
HAVING COUNT(*) > 1

UNION ALL

SELECT 'transactions', transaction_id, COUNT(*)
FROM transactions
GROUP BY transaction_id
HAVING COUNT(*) > 1

UNION ALL

SELECT 'transaction_items', item_id, COUNT(*)
FROM transaction_items
GROUP BY item_id
HAVING COUNT(*) > 1

UNION ALL

SELECT 'refunds', refund_id, COUNT(*)
FROM refunds
GROUP BY refund_id
HAVING COUNT(*) > 1;

SELECT COUNT(*) from customers WHERE customer_id IS NULL;
SELECT COUNT(*) from products WHERE product_id IS NULL;
SELECT COUNT(*) from refunds WHERE refund_id IS NULL;
SELECT COUNT(*) from stores WHERE store_id IS NULL;
SELECT COUNT(*) from transaction_items WHERE item_id IS NULL;
SELECT COUNT(*) from transactions WHERE transaction_id IS NULL;

SELECT COUNT(*) AS unmatched_customers
FROM transactions t
LEFT JOIN customers c
    ON t.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

SELECT COUNT(*)
FROM transactions t
LEFT JOIN stores s
	ON t.store_id=s.store_id
WHERE s.store_id is null;


SELECT COUNT(*)
FROM transaction_items ti
LEFT JOIN transactions t
	ON ti.transaction_id = t.transaction_id
WHERE t.transaction_id IS NULL;

SELECT COUNT(*) AS Unmatched_product
FROM transaction_items ti
LEFT JOIN products p
	on ti.product_id = p.product_id
WHERE p.product_id is null;


SELECT 
	SUM(CASE WHEN signup_date IS NULL THEN 1 ELSE 0 END) AS missing_sign_up,
	SUM(CASE WHEN loyalty_tier IS NULL THEN 1 ELSE 0 END) AS missing_loyalty,
    SUM(CASE WHEN home_borough IS NULL THEN 1 ELSE 0 END) AS missing_home
FROM customers;

SELECT 
	SUM(CASE WHEN store_name IS NULL THEN 1 ELSE 0 END) AS missing_store_name,
	SUM(CASE WHEN borough IS NULL THEN 1 ELSE 0 END) AS missing_borough,
    SUM(CASE WHEN store_format IS NULL THEN 1 ELSE 0 END) AS missing_store_format,
	SUM(CASE WHEN opened_date IS NULL THEN 1 ELSE 0 END) AS missing_opened_date
FROM stores;


SELECT 
	SUM(CASE WHEN product_id IS NULL THEN 1 ELSE 0 END) AS missing_product_id,
	SUM(CASE WHEN product_name IS NULL THEN 1 ELSE 0 END) AS missing_product_name,
    SUM(CASE WHEN category IS NULL THEN 1 ELSE 0 END) AS missing_category,
	SUM(CASE WHEN standard_price IS NULL THEN 1 ELSE 0 END) AS missing_standard_price
FROM products;



SELECT
    t.transaction_id,
    t.total_amount,
    SUM(ti.line_total) AS calculated_total
FROM transactions t
LEFT JOIN transaction_items ti
    ON t.transaction_id = ti.transaction_id
GROUP BY
    t.transaction_id,
    t.total_amount;


SELECT t.transaction_id, t.total_amount,
SUM(r.refund_amount) Total_refund_amount
FROM refunds r
LEFT JOIN transactions t
	ON r.transaction_id=t.transaction_id
group by 
t.transaction_id, t.total_amount
HAVING sum(r.refund_amount)>t.total_amount; 


SELECT
    r.refund_id,
    r.transaction_id,
    t.transaction_datetime,
    r.refund_datetime
FROM refunds r
LEFT JOIN transactions t
    ON r.transaction_id = t.transaction_id
WHERE r.refund_datetime < t.transaction_datetime;

SELECT
    item_id,
    quantity,
    unit_price,
    discount_amount,
    line_total,
    (quantity * unit_price) - discount_amount AS new_line_total
FROM transaction_items
WHERE ROUND(line_total, 2) <>
      ROUND((quantity * unit_price) - discount_amount, 2);
      
SELECT
	item_id
	unit_price,
    line_total,
    discount_amount
FROM transaction_items
WHERE unit_price<=0 
	OR quantity<0
	OR line_total<=0
	OR  discount_amount<0;


	


