
USE ElectroMart;

SELECT
    YEAR(o.order_date) AS Sales_year,
    CASE
        WHEN cu.region IN ('U.K.', 'UK', 'United Kingdom')
            THEN 'Unspecified Region'
        ELSE cu.region
    END AS Region,
    SUM(
        oi.unit_selling_price_gbp
        * oi.quantity
        * (1.0 - oi.discount_rate)
    ) AS Total_Revenue
FROM customers cu
INNER JOIN orders o
    ON o.customer_id = cu.customer_id
INNER JOIN order_items oi
    ON oi.order_id = o.order_id
GROUP BY
    YEAR(o.order_date),
    CASE
        WHEN cu.region IN ('U.K.', 'UK', 'United Kingdom')
            THEN 'Unspecified Region'
        ELSE cu.region
    END
ORDER BY
    Sales_year,
    Total_Revenue DESC;
