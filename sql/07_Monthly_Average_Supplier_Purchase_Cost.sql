USE ElectroMart

SELECT 
	YEAR(sc.cost_month) AS sales_year,
	MONTH(sc.cost_month) AS sales_month,
	AVG(sc.unit_purchase_cost_gbp) AS avg_purchase_cost
FROM supplier_cost_history sc
GROUP BY YEAR(sc.cost_month), MONTH(sc.cost_month)
ORDER BY sales_year, sales_month
