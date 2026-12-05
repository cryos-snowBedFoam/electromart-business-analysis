USE ElectroMart

SELECT 
	YEAR(o.order_date) AS sales_year,
	MONTH(o.order_date) AS sales_month,
	COUNT(DISTINCT o.customer_id) AS active_customers
FROM orders o
GROUP BY YEAR(o.order_date), MONTH(o.order_date)
ORDER BY sales_year, sales_month

SELECT 
	YEAR(o.order_date) AS sales_year,
	COUNT(DISTINCT o.customer_id) AS active_customers
FROM orders o
GROUP BY YEAR(o.order_date)
ORDER BY sales_year