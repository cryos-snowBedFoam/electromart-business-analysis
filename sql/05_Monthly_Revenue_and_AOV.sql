
USE ElectroMart

;WITH year_month_revenue AS
(
	SELECT 
		YEAR(o.order_date) sales_year,
	    MONTH(o.order_date) sales_month, 
		SUM(oi.unit_selling_price_gbp * oi.quantity *(1.-oi.discount_rate)) AS total_revenue
	FROM orders o
		INNER JOIN order_items oi ON oi.order_id = o.order_id
	GROUP BY YEAR(o.order_date), MONTH(o.order_date)
),
year_month_orders AS
(
	SELECT
		YEAR(o.order_date) AS sales_year,
		MONTH(o.order_date) sales_month,
		COUNT(o.order_id) orders_volume
	FROM orders o
	GROUP BY YEAR(o.order_date), MONTH(o.order_date)
)

SELECT 
    ymr.sales_year,
	ymr.sales_month,
    ymr.total_revenue,
    ymo.orders_volume,
    ymr.total_revenue / ymo.orders_volume AS AOV
FROM year_month_revenue ymr
INNER JOIN year_month_orders ymo 
    ON ymo.sales_year = ymr.sales_year AND ymo.sales_month = ymr.sales_month

ORDER BY ymr.sales_year, ymr.sales_month