-- Customer acquisition status
WITH customer_first_order AS (
    SELECT 
        customer_id,
        min(order_purchase_timestamp) as first_order_date
    FROM cleaned_olist_orders_dataset
    where order_status = 'delivered'
    group by customer_id
),

daliy_new_customers as (
    SELECT
        date(cfo.first_order_date) as acquisition_date,
        count(DISTINCT cfo.customer_id) AS new_customer,
        round(sum(oi.price),2) AS first_order_total_sales
    FROM customer_first_order cfo 
    join cleaned_olist_orders_dataset O 
        on cfo.customer_id = o.customer_id
        and cfo.first_order_date = o.order_purchase_timestamp
    join cleaned_olist_order_items_dataset oi
        on o.order_id COLLATE utf8mb4_0900_ai_ci = oi.order_id COLLATE utf8mb4_0900_ai_ci
    group by date(cfo.first_order_date)
    order by acquisition_date
  )
  
  select*from daliy_new_customers;
  
