USE ElectroMart

SELECT 
	YEAR(o.order_date) AS sales_year,
	SUM(oi.unit_selling_price_gbp*oi.quantity) AS tot_rev_bef_disc,
	SUM(oi.unit_selling_price_gbp*oi.quantity*(1.-oi.discount_rate)) AS tot_rev_aft_disc,
	SUM(oi.unit_selling_price_gbp*oi.quantity*oi.discount_rate) AS tot_rev_reduction,
	AVG(oi.discount_rate) AS avg_disc
FROM orders o
	INNER JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY YEAR(o.order_date)
ORDER BY sales_year