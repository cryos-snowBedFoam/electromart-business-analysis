USE ElectroMart

SELECT 
	YEAR(o.order_date) AS sales_year,
	COUNT(o.order_id) AS delivered_orders,
	AVG(1.0*DATEDIFF(DAY, o.order_date, o.actual_delivery_date)) AS avg_delivery_time_days,
	ROUND(100.* SUM(
	CASE
		WHEN o.actual_delivery_date < o.promised_delivery_date THEN 1.
		ELSE 0.
	END
	)/COUNT(o.order_id), 2) AS early_delivery_rate,
	ROUND(100.* SUM(
	CASE
		WHEN o.actual_delivery_date = o.promised_delivery_date THEN 1.
		ELSE 0.
	END
	)/COUNT(o.order_id), 2) AS on_time_delivery_rate,
	ROUND(100.* SUM(
	CASE
		WHEN o.actual_delivery_date > o.promised_delivery_date THEN 1.
		ELSE 0
	END
	)/COUNT(o.order_id),2) AS late_delivery_rate

FROM orders o
WHERE 
	o.actual_delivery_date >= o.dispatch_date
    AND o.actual_delivery_date IS NOT NULL
	AND o.promised_delivery_date IS NOT NULL
	AND o.dispatch_date IS NOT NULL
GROUP BY YEAR(o.order_date)
ORDER BY sales_year
