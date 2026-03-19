WITH daily_sales AS (
    SELECT
        DATE(o.order_purchase_timestamp) AS order_date,
        COUNT(DISTINCT o.order_id) AS order_count,
        ROUND(SUM(oi.price),2) AS total_sales,
        COUNT(oi.order_item_id) AS total_item_sold
    FROM cleaned_olist_orders_dataset o 
    JOIN cleaned_olist_order_items_dataset oi 
         ON o.order_id COLLATE utf8mb4_0900_ai_ci = oi.order_id COLLATE utf8mb4_0900_ai_ci
    WHERE o.order_status = 'delivered'
    GROUP BY DATE(o.order_purchase_timestamp)
)
SELECT * FROM daily_sales ORDER BY order_date
INTO OUTFILE 'C:/ProgramData/MySQL/MySQL Server 9.5/Uploads/time_series_analysis.csv'
FIELDS TERMINATED BY ','          
OPTIONALLY ENCLOSED BY '"'        
LINES TERMINATED BY '\r\n';

