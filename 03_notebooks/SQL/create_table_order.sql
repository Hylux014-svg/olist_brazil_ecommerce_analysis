-- 創建臨時表（所有字段為文本，避免任何格式驗證）
CREATE TABLE `temp_orders_all_text` (
  `order_id` varchar(255) NULL,
  `customer_id` varchar(255) NULL,
  `order_status` varchar(255) NULL,
  `order_purchase_timestamp` varchar(255) NULL,  -- 時間先存為文本
  `order_approved_at` varchar(255) NULL,
  `order_delivered_carrier_date` varchar(255) NULL,
  `order_delivered_customer_date` varchar(255) NULL,
  `order_estimated_delivery_date` varchar(255) NULL,
  `delivery_days` varchar(255) NULL  -- 數字也先存文本
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `cleaned_olist_orders_dataset` (
  `order_id` varchar(50) PRIMARY KEY,  -- 訂單ID做主鍵，避免重複
  `customer_id` varchar(50) NULL,
  `order_status` varchar(20) NULL,
  `order_purchase_timestamp` DATETIME NULL,  -- 最終的時間格式
  `order_approved_at` DATETIME NULL,
  `order_delivered_carrier_date` DATETIME NULL,
  `order_delivered_customer_date` DATETIME NULL,
  `order_estimated_delivery_date` DATETIME NULL,
  `delivery_days` int NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 第二步：把臨時表的文本時間轉換為DATETIME，插入正式表
INSERT INTO cleaned_olist_orders_dataset
SELECT 
  order_id,
  customer_id,
  order_status,
  -- 核心：格式字符串 %Y-%m-%d 匹配橫線格式，%H:%i:%s 匹配時間
  STR_TO_DATE(order_purchase_timestamp, '%Y-%m-%d %H:%i:%s') AS order_purchase_timestamp,
  STR_TO_DATE(order_approved_at, '%Y-%m-%d %H:%i:%s') AS order_approved_at,
  STR_TO_DATE(order_delivered_carrier_date, '%Y-%m-%d %H:%i:%s') AS order_delivered_carrier_date,
  STR_TO_DATE(order_delivered_customer_date, '%Y-%m-%d %H:%i:%s') AS order_delivered_customer_date,
  STR_TO_DATE(order_estimated_delivery_date, '%Y-%m-%d %H:%i:%s') AS order_estimated_delivery_date,
  -- 轉換delivery_days為數字
  IF(delivery_days REGEXP '^[0-9]+$', CAST(delivery_days AS UNSIGNED), 0) AS delivery_days
FROM temp_orders_all_text
-- 只導入格式正確的行，避免無效數據導致錯誤
WHERE 
  order_id IS NOT NULL 
  AND order_id != ''
  -- 過濾出符合橫線時間格式的行
  AND order_purchase_timestamp REGEXP '^[0-9]{4}-[0-9]{1,2}-[0-9]{1,2} [0-9]{2}:[0-9]{2}:[0-9]{2}$';