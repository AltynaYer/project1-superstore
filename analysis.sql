-- 1. Quick data quality check
SELECT
  COUNT(*)                        AS total_rows,
  COUNT(order_id)                 AS non_null_orders,
  COUNT(DISTINCT order_id)        AS unique_orders,
  SUM(CASE WHEN profit IS NULL THEN 1 ELSE 0 END) AS null_profit_rows
FROM superstore;

-- 2. Total sales, profit, and margin by sub-category
SELECT
  category,
  sub_category,
  ROUND(SUM(sales), 2)            AS total_sales,
  ROUND(SUM(profit), 2)           AS total_profit,
  ROUND(
    SUM(profit) * 100.0
    / NULLIF(SUM(sales), 0), 1
  )                               AS profit_margin_pct
FROM superstore
GROUP BY category, sub_category
ORDER BY total_profit DESC;

-- 3. Regional breakdown by customer segment
SELECT
  region,
  segment,
  COUNT(DISTINCT order_id)        AS num_orders,
  ROUND(SUM(sales), 2)            AS total_sales,
  ROUND(SUM(profit), 2)           AS total_profit
FROM superstore
GROUP BY region, segment
ORDER BY region, total_profit DESC;

-- 4. Discount buckets: how does discounting affect profit?
SELECT
  CASE
    WHEN discount = 0           THEN 'No discount'
    WHEN discount <= 0.20       THEN '1-20%'
    WHEN discount <= 0.40       THEN '21-40%'
    ELSE                             'Over 40%'
  END                           AS discount_bucket,
  COUNT(*)                      AS num_rows,
  ROUND(AVG(profit), 2)         AS avg_profit_per_row,
  ROUND(SUM(profit), 2)         AS total_profit
FROM superstore
GROUP BY discount_bucket
ORDER BY avg_profit_per_row DESC;
