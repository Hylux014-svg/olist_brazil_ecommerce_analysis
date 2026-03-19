# Data Dictionary
This document describes the structure, field definitions, and business use cases of the core datasets used in this project, sourced from the Kaggle Olist Brazilian E-commerce Dataset.

## Core Dataset List
### 1. orders - Order Master Table
**Business Purpose**: Tracks the full lifecycle status and timestamps of all platform orders, serving as the core fact table for order analysis.
| Field Name | Data Type | Field Definition |
| --- | --- | --- |
| order_id | VARCHAR | Unique order identifier (Primary Key) |
| customer_id | VARCHAR | Unique customer identifier, linked to the customers table |
| order_status | VARCHAR | Order status (delivered/shipped/canceled/unavailable, etc.) |
| order_purchase_timestamp | DATETIME | Order creation/purchase time |
| order_approved_at | DATETIME | Payment approval time for the order |
| order_delivered_carrier_date | DATETIME | Time the order was handed over to the logistics carrier |
| order_delivered_customer_date | DATETIME | Time the order was delivered to the customer |
| order_estimated_delivery_date | DATETIME | Estimated delivery date for the order |

### 2. customers - Customer Table
**Business Purpose**: Stores customer basic information and geographic location for customer profiling and regional analysis.
| Field Name | Data Type | Field Definition |
| --- | --- | --- |
| customer_id | VARCHAR | Unique customer identifier (Primary Key), linked to the orders table |
| customer_unique_id | VARCHAR | Global unique customer ID, used to identify multiple orders from the same customer |
| customer_zip_code_prefix | VARCHAR | Customer zip code prefix, linked to the geolocation table |
| customer_city | VARCHAR | Customer's city of residence |
| customer_state | VARCHAR | Customer's state of residence (Brazilian administrative division) |

### 3. order_items - Order Line Items Table
**Business Purpose**: Records product, pricing, and seller information for each item within an order, the core table for product and sales analysis.
| Field Name | Data Type | Field Definition |
| --- | --- | --- |
| order_id | VARCHAR | Order ID, linked to the orders table |
| order_item_id | INT | Line item sequence number within an order |
| product_id | VARCHAR | Unique product identifier, linked to the products table |
| seller_id | VARCHAR | Unique seller identifier |
| shipping_limit_date | DATETIME | Seller's shipping deadline |
| price | DECIMAL | Unit price of the product |
| freight_value | DECIMAL | Shipping fee for the product |

### 4. payments - Payments Table
**Business Purpose**: Records payment method, amount, and installment information for orders, used for payment behavior analysis.
| Field Name | Data Type | Field Definition |
| --- | --- | --- |
| order_id | VARCHAR | Order ID, linked to the orders table |
| payment_sequential | INT | Payment sequence number (for multiple payment methods on a single order) |
| payment_type | VARCHAR | Payment method (credit_card/boleto/voucher/debit_card, etc.) |
| payment_installments | INT | Number of payment installments |
| payment_value | DECIMAL | Transaction amount for this payment |

### 5. products - Products Table
**Business Purpose**: Stores product basic information, category, and attributes for product-level analysis.
| Field Name | Data Type | Field Definition |
| --- | --- | --- |
| product_id | VARCHAR | Unique product identifier (Primary Key), linked to the order_items table |
| product_category_name | VARCHAR | Product category name (Portuguese) |
| product_category_name_english | VARCHAR | Product category name (English) |
| product_name_lenght | INT | Product name character length |
| product_description_lenght | INT | Product description character length |
| product_photos_qty | INT | Number of product photos |
| product_weight_g | INT | Product weight (grams) |
| product_length_cm | INT | Product length (centimeters) |
| product_height_cm | INT | Product height (centimeters) |
| product_width_cm | INT | Product width (centimeters) |

### 6. order_reviews - Order Reviews Table
**Business Purpose**: Stores customer ratings and review content for orders, used for customer experience and product reputation analysis.
| Field Name | Data Type | Field Definition |
| --- | --- | --- |
| review_id | VARCHAR | Unique review identifier |
| order_id | VARCHAR | Order ID, linked to the orders table |
| review_score | INT | Customer rating (1-5 scale) |
| review_comment_title | VARCHAR | Review title |
| review_comment_message | TEXT | Review content |
| review_creation_date | DATETIME | Review creation time |
| review_answer_timestamp | DATETIME | Seller response time |