USE ElectroMart

;WITH customer_order_frequency AS
(
	SELECT
		YEAR(o.order_date) AS sales_year,
		o.customer_id,
		COUNT(o.order_ID) AS total_orders
	FROM orders o
	GROUP BY YEAR(o.order_date), o.customer_id 
),
annual_customer_summary AS
(
	SELECT 
		cof.sales_year,
		SUM(CASE WHEN cof.total_orders >= 2 THEN 1 ELSE 0 END) AS repeat_customers,
		SUM(CASE WHEN cof.total_orders = 1 THEN 1 ELSE 0 END) AS single_order_customers,
		SUM(CASE WHEN cof.total_orders > 0 THEN 1 ELSE 0 END) AS active_customers

	FROM customer_order_frequency cof
	GROUP BY cof.sales_year

)
SELECT
	acs.sales_year,
	acs.active_customers,
	acs.repeat_customers,
	acs.single_order_customers,
	ROUND(100.0 * acs.repeat_customers / NULLIF(acs.active_customers, 0), 2) AS repeat_purchase_rate_pct

FROM annual_customer_summary acs


