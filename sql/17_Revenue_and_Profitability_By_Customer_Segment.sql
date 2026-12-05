USE ElectroMart

SELECT
	c.customer_segment,
	SUM(oi.unit_selling_price_gbp*oi.quantity*(1.-oi.discount_rate)) AS total_revenue,
	SUM(sc.unit_purchase_cost_gbp*oi.quantity) AS COGS,
	SUM(oi.unit_selling_price_gbp*oi.quantity*(1.-oi.discount_rate))-SUM(sc.unit_purchase_cost_gbp*oi.quantity) AS gross_profit,
	ROUND(
	100. * (SUM(oi.unit_selling_price_gbp*oi.quantity*(1.-oi.discount_rate))-SUM(sc.unit_purchase_cost_gbp*oi.quantity))/NULLIF(
		SUM(oi.unit_selling_price_gbp*oi.quantity*(1.-oi.discount_rate)), 0), 2) AS gross_profit_margin

	
FROM customers c
INNER JOIN orders o
	ON o.customer_id = c.customer_id
INNER JOIN order_items oi 
	ON oi.order_id = o.order_id
INNER JOIN supplier_cost_history sc 
	ON sc.product_id = oi.product_id 
	AND YEAR(sc.cost_month) = YEAR(o.order_date) 
	AND MONTH(sc.cost_month) = MONTH(o.order_date)
GROUP BY c.customer_segment

USE ElectroMart

SELECT
	YEAR(o.order_date) AS sales_year,
	c.customer_segment,
	SUM(oi.unit_selling_price_gbp*oi.quantity*(1.-oi.discount_rate)) AS total_revenue,
	SUM(sc.unit_purchase_cost_gbp*oi.quantity) AS COGS,
	SUM(oi.unit_selling_price_gbp*oi.quantity*(1.-oi.discount_rate))-SUM(sc.unit_purchase_cost_gbp*oi.quantity) AS gross_profit,
	ROUND(
	100. * (SUM(oi.unit_selling_price_gbp*oi.quantity*(1.-oi.discount_rate))-SUM(sc.unit_purchase_cost_gbp*oi.quantity))/NULLIF(
		SUM(oi.unit_selling_price_gbp*oi.quantity*(1.-oi.discount_rate)), 0), 2) AS gross_profit_margin

	
FROM customers c
INNER JOIN orders o
	ON o.customer_id = c.customer_id
INNER JOIN order_items oi 
	ON oi.order_id = o.order_id
INNER JOIN supplier_cost_history sc 
	ON sc.product_id = oi.product_id 
	AND YEAR(sc.cost_month) = YEAR(o.order_date) 
	AND MONTH(sc.cost_month) = MONTH(o.order_date)
GROUP BY c.customer_segment, YEAR(o.order_date)