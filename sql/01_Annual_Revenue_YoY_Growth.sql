USE ElectroMart

;WITH Annual_Revenue AS
(
	SELECT YEAR(o.order_date) Sales_Year, SUM(oi.unit_selling_price_gbp * oi.quantity *(1.-oi.discount_rate)) AS Total_Revenue
	FROM orders o
		INNER JOIN order_items oi ON oi.order_id = o.order_id
	GROUP BY YEAR(o.order_date)
),
Revenue_With_Previous_Year AS
(
	SELECT
		Sales_Year,
		Total_Revenue,
		LAG(Total_Revenue) OVER (ORDER BY Sales_Year) AS Previous_Year_Revenue
	FROM Annual_Revenue
)


SELECT 
	Sales_Year,
	Total_Revenue,
	CAST(
    ROUND(
        100.0 * (Total_Revenue - Previous_Year_Revenue)
        / NULLIF(Previous_Year_Revenue, 0),
        2
		) AS DECIMAL(10,2)
		) AS Y_O_Y
FROM Revenue_With_Previous_Year;