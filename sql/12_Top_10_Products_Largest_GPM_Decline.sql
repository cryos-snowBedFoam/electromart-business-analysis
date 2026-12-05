USE ElectroMart

;WITH product_profitability AS
(
	SELECT 
		YEAR(o.order_date) AS sales_year,
		p.product_id,
		p.product_name,
		SUM(oi.unit_selling_price_gbp*oi.quantity*(1.-oi.discount_rate)) AS total_revenue,
		SUM(sc.unit_purchase_cost_gbp*oi.quantity) AS COGS,
		SUM(oi.unit_selling_price_gbp*oi.quantity*(1.-oi.discount_rate))-SUM(sc.unit_purchase_cost_gbp*oi.quantity) AS gross_profit,
		ROUND(
		100. * (SUM(oi.unit_selling_price_gbp*oi.quantity*(1.-oi.discount_rate))-SUM(sc.unit_purchase_cost_gbp*oi.quantity))/NULLIF(
			SUM(oi.unit_selling_price_gbp*oi.quantity*(1.-oi.discount_rate)), 0), 2)AS gross_profit_margin

	
	FROM orders o 
	INNER JOIN order_items oi 
		ON oi.order_id = o.order_id
	INNER JOIN supplier_cost_history sc 
		ON sc.product_id = oi.product_id AND YEAR(sc.cost_month) = YEAR(o.order_date) AND MONTH(sc.cost_month) = MONTH(o.order_date)
	INNER JOIN products p
		ON p.product_id = oi.product_id
	GROUP BY YEAR(o.order_date), p.product_id, p.product_name
),
product_profitability_year AS
(
SELECT 
	pp.product_id,
	pp.product_name,
	MAX(CASE
        WHEN sales_year = 2024 THEN gross_profit_margin
    END) AS gpm_2024,
	MAX(CASE
        WHEN sales_year = 2025 THEN gross_profit_margin
    END) AS gpm_2025
	FROM product_profitability pp
	GROUP BY pp.product_id, pp.product_name
)

SELECT 
	ppy.product_id,
	ppy.product_name,
	ppy.gpm_2024,
	ppy.gpm_2025,
	(ppy.gpm_2025 - ppy.gpm_2024)AS margin_change
FROM product_profitability_year ppy
ORDER BY margin_change ASC