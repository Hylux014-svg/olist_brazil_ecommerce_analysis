WITH order_summary AS (
  SELECT 
      o.customer_id,
      o.order_id,
      o.order_purchase_timestamp,
      p.payment_value
  FROM cleaned_olist_orders_dataset o 
  JOIN olist_order_payments_dataset p
      ON o.order_id COLLATE utf8mb4_unicode_ci = p.order_id COLLATE utf8mb4_unicode_ci
  WHERE o.order_status = 'delivered'
),
customer_rfm AS (
  SELECT 
      customer_id,
      -- the last purchase time
      DATEDIFF(
      (SELECT max(order_purchase_timestamp)FROM order_summary)
      ,(max(order_purchase_timestamp))
      ) AS recency_day,
      -- number of orders
      count(DISTINCT order_id) as frequency,
      -- total amounts
      round(sum(payment_value),2) as monetary
  FROM order_summary
  GROUP BY customer_id
),

rfm_ntile AS (
  SELECT
      customer_id,
      recency_day,
      frequency,
      monetary,
      -- R: 1=Highest (most active), 4=Lowest (inactive)
      NTILE(4) OVER (ORDER BY recency_day ASC) AS r_ntile,
      -- F: 1=Highest (most frequent), 4=Lowest (least frequent)
      NTILE(4) OVER (ORDER BY frequency DESC) AS f_ntile,
      -- M: 1=Highest (highest value), 4=Lowest (lowest value)
      NTILE(4) OVER (ORDER BY monetary DESC) AS m_ntile
  FROM customer_rfm
),
rfm_labeled AS (
  SELECT
      rn.customer_id,
      rn.recency_day,
      rn.frequency,
      rn.monetary,
      -- R label: High/Medium/Low
      CASE
          WHEN rn.r_ntile = 1 THEN 'High'
          WHEN rn.r_ntile IN (2,3) THEN 'Medium'
          ELSE 'Low'
      END AS r_label,
      -- F label: High/Medium/Low
      CASE
          WHEN rn.f_ntile = 1 THEN 'High'
          WHEN rn.f_ntile IN (2,3) THEN 'Medium'
          ELSE 'Low'
      END AS f_label,
      -- M label: High/Medium/Low
      CASE
          WHEN rn.m_ntile = 1 THEN 'High'
          WHEN rn.m_ntile IN (2,3) THEN 'Medium'
          ELSE 'Low'
      END AS m_label
  FROM rfm_ntile rn
),
rfm_segmented AS (
  SELECT
      *,
      -- Customer segments (English version)
      CASE
          WHEN r_label = 'High' AND f_label = 'High' AND m_label = 'High' THEN 'Core Loyal Customers'
          WHEN r_label = 'High' AND f_label = 'Low' AND m_label = 'High' THEN 'Potential High-Value Customers'
          WHEN r_label = 'High' AND m_label IN ('Medium','Low') THEN 'New Active Customers'
          WHEN r_label = 'Low' AND m_label = 'High' THEN 'Inactive High-Value Customers'
          ELSE 'Churned Potential Customers'
      END AS customer_segment
  FROM rfm_labeled
)
-- Final output (all English fields)
SELECT 
    customer_id,
    recency_day,
    frequency,
    monetary,
    r_label,
    f_label,
    m_label,
    customer_segment
FROM rfm_segmented;