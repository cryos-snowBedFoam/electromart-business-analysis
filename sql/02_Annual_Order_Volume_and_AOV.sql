
USE ElectroMart

;WITH Annual_Revenue AS
(
	SELECT 
		YEAR(o.order_date) Sales_Year, 
		SUM(oi.unit_selling_price_gbp * oi.quantity *(1.-oi.discount_rate)) AS Total_Revenue
	FROM orders o
		INNER JOIN order_items oi ON oi.order_id = o.order_id
	GROUP BY YEAR(o.order_date)
),
Annual_Orders AS
(
	SELECT
		YEAR(o.order_date) AS Sales_year,
		COUNT(o.order_id) Orders_volume
	FROM orders o
	GROUP BY YEAR(o.order_date)
)

SELECT 
    ar.Sales_Year,
    ar.Total_Revenue,
    ao.Orders_Volume,
    ar.Total_Revenue / ao.Orders_Volume AS AOV
FROM Annual_Revenue ar
INNER JOIN Annual_Orders ao 
    ON ar.Sales_Year = ao.Sales_Year;