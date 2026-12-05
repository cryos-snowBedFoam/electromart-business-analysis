
USE ElectroMart;

;WITH yearMonth_purchase_cost AS
(
    -- Monthly unweighted average supplier cost
    SELECT
        YEAR(sc.cost_month) AS sales_year,
        MONTH(sc.cost_month) AS sales_month,
        AVG(sc.unit_purchase_cost_gbp) AS avg_purchase_cost
    FROM supplier_cost_history sc
    GROUP BY
        YEAR(sc.cost_month),
        MONTH(sc.cost_month)
),
year_purchase_cost AS
(
    -- Annual unweighted average supplier cost
    SELECT
        ympc.sales_year,
        AVG(ympc.avg_purchase_cost) AS avg_annual_purchase_cost
    FROM yearMonth_purchase_cost ympc
    GROUP BY ympc.sales_year
),
year_weighted_purchase_cost AS
(
    -- Annual sales-weighted average supplier cost per unit
    SELECT
        YEAR(o.order_date) AS sales_year,
        SUM(sc.unit_purchase_cost_gbp * oi.quantity) AS total_cogs,
        SUM(oi.quantity) AS total_units_sold,
        SUM(sc.unit_purchase_cost_gbp * oi.quantity)
            / NULLIF(SUM(oi.quantity), 0) AS avg_weighted_purchase_cost
    FROM orders o
    INNER JOIN order_items oi
        ON oi.order_id = o.order_id
    INNER JOIN supplier_cost_history sc
        ON sc.product_id = oi.product_id
        AND YEAR(sc.cost_month) = YEAR(o.order_date)
        AND MONTH(sc.cost_month) = MONTH(o.order_date)
    GROUP BY YEAR(o.order_date)
),
annual_cost_comparison AS
(
    SELECT
        ypc.sales_year,
        ypc.avg_annual_purchase_cost,
        ywpc.avg_weighted_purchase_cost
    FROM year_purchase_cost ypc
    INNER JOIN year_weighted_purchase_cost ywpc
        ON ywpc.sales_year = ypc.sales_year
)
SELECT
    sales_year,

    -- Unweighted average and YoY change
    avg_annual_purchase_cost,

    LAG(avg_annual_purchase_cost)
        OVER (ORDER BY sales_year) AS previous_year_unweighted_cost,

    100.0 *
    (
        avg_annual_purchase_cost -
        LAG(avg_annual_purchase_cost)
            OVER (ORDER BY sales_year)
    )
    /
    NULLIF(
        LAG(avg_annual_purchase_cost)
            OVER (ORDER BY sales_year),
        0
    ) AS unweighted_cost_change_pct,

    -- Sales-weighted average and YoY change
    avg_weighted_purchase_cost,

    LAG(avg_weighted_purchase_cost)
        OVER (ORDER BY sales_year) AS previous_year_weighted_cost,

    100.0 *
    (
        avg_weighted_purchase_cost -
        LAG(avg_weighted_purchase_cost)
            OVER (ORDER BY sales_year)
    )
    /
    NULLIF(
        LAG(avg_weighted_purchase_cost)
            OVER (ORDER BY sales_year),
        0
    ) AS weighted_cost_change_pct

FROM annual_cost_comparison
ORDER BY sales_year;
