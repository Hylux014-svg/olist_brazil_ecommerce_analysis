CREATE TABLE `temp_order_items_all_text` (
  `order_id` varchar(255) NULL,
  `order_item_id` varchar(255) NULL,
  `product_id` varchar(255) NULL,
  `seller_id` varchar(255) NULL,
  `shipping_limit_date` varchar(255) NULL,  -- Store date as text first
  `price` varchar(255) NULL,
  `freight_value` varchar(255) NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `cleaned_olist_order_items_dataset` (
  `order_id` varchar(50) NOT NULL,  -- PRIMARY KEY part 1: NOT NULL required
  `order_item_id` int NOT NULL,     -- PRIMARY KEY part 2: NOT NULL required
  `product_id` varchar(50) NULL,
  `seller_id` varchar(50) NULL,
  `shipping_limit_date` DATETIME NULL,  -- Final datetime format
  `price` double NULL,
  `freight_value` double NULL,
  -- Composite PRIMARY KEY (order_id + order_item_id) - unique for each order item
  PRIMARY KEY (`order_id`, `order_item_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO cleaned_olist_order_items_dataset
SELECT 
  order_id,
  -- Convert order_item_id to integer (ensure NOT NULL for PRIMARY KEY)
  IF(order_item_id REGEXP '^[0-9]+$', CAST(order_item_id AS UNSIGNED), 1) AS order_item_id,
  product_id,
  seller_id,
  -- Convert text date to DATETIME format
  STR_TO_DATE(shipping_limit_date, '%Y-%m-%d %H:%i:%s') AS shipping_limit_date,
  -- Convert price and freight_value to double
  IF(price REGEXP '^[0-9]+(\\.[0-9]+)?$', CAST(price AS DOUBLE), NULL) AS price,
  IF(freight_value REGEXP '^[0-9]+(\\.[0-9]+)?$', CAST(freight_value AS DOUBLE), NULL) AS freight_value
FROM temp_order_items_all_text
-- Filter out invalid rows to ensure PRIMARY KEY fields are NOT NULL
WHERE 
  order_id IS NOT NULL 
  AND order_id != ''  -- Ensure order_id is not empty (NOT NULL)
  AND order_item_id REGEXP '^[0-9]+$'  -- Ensure order_item_id is valid number
  -- Filter rows with valid datetime format
  AND shipping_limit_date REGEXP '^[0-9]{4}-[0-9]{1,2}-[0-9]{1,2} [0-9]{2}:[0-9]{2}:[0-9]{2}$';