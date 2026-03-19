WITH customer_first_order AS (
    SELECT
        customer_id,
        MIN(order_purchase_timestamp) AS first_order_date,  -- 首次下单日期
        COUNT(DISTINCT order_id) AS total_orders            -- 总下单次数
    FROM cleaned_olist_orders_dataset
    WHERE order_status = 'delivered'
    GROUP BY customer_id
)
SELECT
    DATE_FORMAT(first_order_date, '%Y-%m') AS cohort_month,
    COUNT(DISTINCT customer_id) AS total_cohort_users,
    SUM(CASE WHEN total_orders >= 2 THEN 1 ELSE 0 END) AS repeat_users_in_cohort,
    ROUND(
        (SUM(CASE WHEN total_orders >= 2 THEN 1 ELSE 0 END) / COUNT(DISTINCT customer_id)) * 100,
        2
    ) AS cohort_repeat_rate
FROM customer_first_order
GROUP BY DATE_FORMAT(first_order_date, '%Y-%m')
ORDER BY cohort_month;