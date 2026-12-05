USE ElectroMart

;WITH Annual_Category_Revenue AS
(
SELECT 
	YEAR(o.order_date) AS Sales_year,
	p.category,
	SUM(oi.unit_selling_price_gbp*oi.quantity*(1.-oi.discount_rate)) AS Total_Revenue
FROM orders o
INNER JOIN order_items oi ON oi.order_id = o.order_id
INNER JOIN products p ON p.product_id = oi.product_id
GROUP BY YEAR(o.order_date), p.category
--ORDER BY Sales_year , p.category
)

SELECT 
	Sales_year,
	category,
	100.*Total_Revenue/SUM(Total_Revenue) OVER (PARTITION BY Sales_year) AS category_abnnual_contribution
FROM Annual_Category_Revenue
ORDER BY Sales_year , category
