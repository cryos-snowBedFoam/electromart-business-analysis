USE ElectroMart

SELECT
	YEAR(o.order_date) AS sales_year,
	c.acquisition_channel,
	COUNT(DISTINCT o.customer_id) AS active_customers,
	COUNT(DISTINCT o.order_id) AS total_orders,
	SUM(oi.unit_selling_price_gbp*oi.quantity*(1.-oi.discount_rate)) AS total_revenue,
	SUM(sc.unit_purchase_cost_gbp*oi.quantity) AS COGS,
	SUM(oi.unit_selling_price_gbp*oi.quantity*(1.-oi.discount_rate))-SUM(sc.unit_purchase_cost_gbp*oi.quantity) AS gross_profit,
	ROUND(
	100. * (SUM(oi.unit_selling_price_gbp*oi.quantity*(1.-oi.discount_rate))-SUM(sc.unit_purchase_cost_gbp*oi.quantity))/NULLIF(
		SUM(oi.unit_selling_price_gbp*oi.quantity*(1.-oi.discount_rate)), 0), 2) AS gross_profit_margin,
	ROUND(SUM(oi.unit_selling_price_gbp*oi.quantity*(1.-oi.discount_rate))/COUNT(DISTINCT o.order_id),2) AS average_order_value
	
FROM customers c
INNER JOIN orders o
	ON o.customer_id = c.customer_id
INNER JOIN order_items oi 
	ON oi.order_id = o.order_id
INNER JOIN supplier_cost_history sc 
	ON sc.product_id = oi.product_id 
	AND YEAR(sc.cost_month) = YEAR(o.order_date) 
	AND MONTH(sc.cost_month) = MONTH(o.order_date)
GROUP BY c.acquisition_channel, YEAR(o.order_date)
ORDER BY sales_year, c.acquisition_channel