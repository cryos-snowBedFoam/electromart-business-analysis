USE ElectroMart

;WITH customers_2024 AS
(
    SELECT DISTINCT
        o.customer_id
    FROM orders o
    WHERE 
        o.order_date >= '2024-01-01'
        AND o.order_date < '2025-01-01'
), 
customers_2025 AS
(
    SELECT DISTINCT
        o.customer_id
    FROM orders o
    WHERE 
        o.order_date >= '2025-01-01'
        AND o.order_date < '2026-01-01'
)

SELECT 	
	COUNT(c25.customer_id) AS retained_customers,
	ROUND(100.*COUNT(c25.customer_id)/(SELECT COUNT(*) FROM customers_2024),2) AS retention_rate_pct
FROM customers_2024 c24
INNER JOIN customers_2025 c25
	ON c25.customer_id = c24.customer_id
