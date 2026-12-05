USE ElectroMart

;WITH first_purchase AS
(
	SELECT 
		o.customer_id,
		MIN(o.order_date) AS first_purchase_date
	FROM orders o
	GROUP BY o.customer_id
),
customer_year_activity AS
(
	SELECT DISTINCT
		YEAR(o.order_date) AS sales_year,
		o.customer_id
	FROM orders o
)

SELECT 
	cya.sales_year,
	CASE
    WHEN YEAR(fp.first_purchase_date) = cya.sales_year 
        THEN 'New'
    ELSE 'Returning'  
	END AS customer_type,
	COUNT(DISTINCT cya.customer_id) AS customer_count
FROM first_purchase fp
INNER JOIN customer_year_activity cya
	ON cya.customer_id = fp.customer_id
GROUP BY 
	cya.sales_year,
	CASE
    WHEN YEAR(fp.first_purchase_date) = cya.sales_year 
        THEN 'New'
    ELSE 'Returning'  
	END
ORDER BY cya.sales_year
