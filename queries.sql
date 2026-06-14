SELECT * FROM customers;

SELECT * FROM customers WHERE city = 'Mumbai';

SELECT c.name, o.order_id, o.total_amount, o.status
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id;

SELECT p.category,
       SUM(p.price * oi.quantity) AS revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY revenue DESC;

SELECT c.name,
       SUM(o.total_amount) AS revenue,
       RANK() OVER (ORDER BY SUM(o.total_amount) DESC) AS rank
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name;


WITH rfm AS (
    SELECT customer_id,
           COUNT(*) AS frequency,
           SUM(total_amount) AS monetary,
           (CURRENT_DATE - MAX(order_date)) AS recency_days
    FROM orders
    GROUP BY customer_id
)
SELECT c.name, rfm.frequency, rfm.monetary, rfm.recency_days,
       CASE
           WHEN recency_days <= 30  AND frequency >= 2 THEN 'Champion'
           WHEN recency_days <= 365 AND frequency >= 1 THEN 'Loyal'
           ELSE 'At Risk'
       END AS segment
FROM rfm
JOIN customers c ON rfm.customer_id = c.customer_id
ORDER BY monetary DESC;

           



