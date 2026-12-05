USE ElectroMart

SELECT 
	YEAR(o.order_date) AS sales_year,
	MONTH(o.order_date) AS sales_month,
	COUNT(o.order_id) AS dispatched_orders,
	AVG(1.0*DATEDIFF(DAY, o.order_date, o.dispatch_date)) AS avg_dispatch_time_days

FROM orders o
WHERE 
	o.dispatch_date >= o.order_date
	AND o.dispatch_date IS NOT NULL
	AND o.order_date IS NOT NULL

GROUP BY YEAR(o.order_date), MONTH(o.order_date)
ORDER BY sales_year, sales_month
