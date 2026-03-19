-- =============================================
-- Step 1: Create temp table 1 - Calculate basic sales metrics (ADJUSTED: no quantity + collation fix)
-- Sales quantity = number of order items (each order item = 1 unit)
-- =============================================
WITH product_sales AS (
    SELECT
        p.product_id,
        p.product_category_name,
        -- Sales quantity: Count of order items (each item = 1 unit, no quantity column)
        COUNT(oi.order_item_id) AS total_sales_quantity,
        -- Total sales amount: Sum of price (each item's price, no quantity multiplication)
        ROUND(SUM(oi.price), 2) AS total_sales_amount
    FROM olist_products_dataset p
    LEFT JOIN cleaned_olist_order_items_dataset oi 
        -- Fix collation conflict:统一使用utf8mb4_0900_ai_ci
        ON p.product_id COLLATE utf8mb4_0900_ai_ci = oi.product_id COLLATE utf8mb4_0900_ai_ci
    GROUP BY p.product_id, p.product_category_name
),

-- =============================================
-- Step 2: Create temp table 2 - Calculate review count and average review score (collation fix)
-- =============================================
product_reviews AS (
    SELECT
        oi.product_id,
        -- Total review count: Number of valid reviews associated with the product
        COUNT(r.review_score) AS total_review_count,
        -- Average review score: Rounded to 2 decimal places, 0 if no reviews
        ROUND(AVG(IFNULL(r.review_score, 0)), 2) AS avg_review_score
    FROM cleaned_olist_order_items_dataset oi
    LEFT JOIN olist_order_reviews_dataset r 
        -- Fix collation conflict for order_id
        ON oi.order_id COLLATE utf8mb4_0900_ai_ci = r.order_id COLLATE utf8mb4_0900_ai_ci
    GROUP BY oi.product_id
),

-- =============================================
-- Step 3: Integrate data + Calculate weighted heat score (collation fix)
-- Weight distribution: Sales quantity (40%) + Sales amount (30%) + Review count (20%) + Review score (10%)
-- Note: Normalize all indicators to 0-1 scale first to avoid unit bias
-- =============================================
product_heat_raw AS (
    SELECT
        ps.product_id,
        ps.product_category_name,
        -- Join with English category translation (collation fix)
        pt.product_category_name_english,
        IFNULL(ps.total_sales_quantity, 0) AS total_sales_quantity,
        IFNULL(ps.total_sales_amount, 0) AS total_sales_amount,
        IFNULL(pr.total_review_count, 0) AS total_review_count,
        IFNULL(pr.avg_review_score, 0) AS avg_review_score,
        -- Calculate max values for each indicator (for normalization)
        MAX(IFNULL(ps.total_sales_quantity, 0)) OVER () AS max_quantity,
        MAX(IFNULL(ps.total_sales_amount, 0)) OVER () AS max_amount,
        MAX(IFNULL(pr.total_review_count, 0)) OVER () AS max_review_count,
        5 AS max_score -- Maximum review score is fixed at 5
    FROM product_sales ps
    LEFT JOIN product_reviews pr 
        -- Fix collation conflict for product_id
        ON ps.product_id COLLATE utf8mb4_0900_ai_ci = pr.product_id COLLATE utf8mb4_0900_ai_ci
    LEFT JOIN product_category_name_translation pt 
        -- Fix collation conflict for product_category_name
        ON ps.product_category_name COLLATE utf8mb4_0900_ai_ci = pt.product_category_name COLLATE utf8mb4_0900_ai_ci
),

product_heat_score AS (
    SELECT
        product_id,
        product_category_name,
        product_category_name_english,
        total_sales_quantity,
        total_sales_amount,
        total_review_count,
        avg_review_score,
        -- Normalize indicators to 0-1 scale
        ROUND(IFNULL(total_sales_quantity / max_quantity, 0), 4) AS norm_quantity,
        ROUND(IFNULL(total_sales_amount / max_amount, 0), 4) AS norm_amount,
        ROUND(IFNULL(total_review_count / max_review_count, 0), 4) AS norm_review_count,
        ROUND(IFNULL(avg_review_score / max_score, 0), 4) AS norm_score,
        -- Calculate weighted heat score (total score range: 0-1)
        ROUND(
            (IFNULL(total_sales_quantity / max_quantity, 0) * 0.4) +
            (IFNULL(total_sales_amount / max_amount, 0) * 0.3) +
            (IFNULL(total_review_count / max_review_count, 0) * 0.2) +
            (IFNULL(avg_review_score / max_score, 0) * 0.1),
            4
        ) AS heat_score
    FROM product_heat_raw
),

-- =============================================
-- Step 4: Classify products by heat score percent rank
-- Classification rules: Top 5% = Blockbuster, 5%-20% = Hot-seller, 20%-80% = Regular, 80%+ = Niche
-- =============================================
product_heat_rank AS (
    SELECT
        *,
        -- Calculate percent rank of heat score (descending order)
        PERCENT_RANK() OVER (ORDER BY heat_score DESC) AS heat_percent_rank
    FROM product_heat_score
)

-- =============================================
-- Final Output: Product heat classification list
-- =============================================
SELECT
    product_id,
    product_category_name,
    product_category_name_english,
    total_sales_quantity,
    total_sales_amount,
    total_review_count,
    avg_review_score,
    heat_score,
    -- Classify products based on percent rank
    CASE
        WHEN heat_percent_rank <= 0.05 THEN 'Blockbuster'
        WHEN heat_percent_rank <= 0.20 THEN 'Hot-seller'
        WHEN heat_percent_rank <= 0.80 THEN 'Regular'
        ELSE 'Niche'
    END AS heat_level,
    -- Output percent rank (for verification)
    ROUND(heat_percent_rank * 100, 2) AS heat_percent
FROM product_heat_rank
-- Filter out invalid products with no sales and no reviews (optional)
WHERE heat_score > 0
ORDER BY heat_score DESC;