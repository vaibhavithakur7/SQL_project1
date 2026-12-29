-- Run setup.sql first
USE olist;

-- Q1. Headline numbers (delivered orders)
SELECT COUNT(DISTINCT o.order_id) AS orders,
       ROUND(SUM(i.price), 2) AS revenue,
       ROUND(SUM(i.price) / COUNT(DISTINCT o.order_id), 2) AS avg_order_value
FROM orders o
JOIN order_items i ON i.order_id = o.order_id
WHERE o.order_status = 'delivered';

-- Q2. Monthly revenue and month-on-month growth
WITH monthly AS (
  SELECT DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS month,
         SUM(i.price) AS revenue
  FROM orders o
  JOIN order_items i ON i.order_id = o.order_id
  WHERE o.order_status = 'delivered'
    AND o.order_purchase_timestamp >= '2017-01-01'
  GROUP BY month
)
SELECT month, ROUND(revenue, 2) AS revenue,
       ROUND(100 * (revenue / LAG(revenue) OVER (ORDER BY month) - 1), 1) AS growth_pct
FROM monthly
ORDER BY month;

-- Q3. Top 8 product categories by revenue
SELECT COALESCE(t.product_category_name_english, 'unknown') AS category,
       ROUND(SUM(i.price), 2) AS revenue
FROM order_items i
JOIN orders o ON o.order_id = i.order_id
JOIN products p ON p.product_id = i.product_id
LEFT JOIN category_translation t ON t.product_category_name = p.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY category
ORDER BY revenue DESC
LIMIT 8;

-- Q4. Top 8 states by revenue, with share of total
SELECT c.customer_state AS state,
       ROUND(SUM(i.price), 2) AS revenue,
       ROUND(100 * SUM(i.price) / SUM(SUM(i.price)) OVER (), 1) AS share_pct
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
JOIN order_items i ON i.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY state
ORDER BY revenue DESC
LIMIT 8;

-- Q5. Do late deliveries get worse reviews?
WITH review AS (
  SELECT order_id, AVG(review_score) AS score
  FROM order_reviews
  GROUP BY order_id
)
SELECT CASE WHEN DATEDIFF(o.order_delivered_customer_date,
                          o.order_estimated_delivery_date) > 0
            THEN 'Late' ELSE 'On time' END AS delivery,
       COUNT(*) AS orders,
       ROUND(AVG(r.score), 2) AS avg_review,
       ROUND(100 * AVG(CASE WHEN r.score <= 2 THEN 1 ELSE 0 END), 1) AS low_review_pct
FROM orders o
JOIN review r ON r.order_id = o.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY delivery
ORDER BY delivery DESC;

-- Q6. Revenue growth, Jan-Aug 2018 vs Jan-Aug 2017
SELECT ROUND(100 * (
         SUM(CASE WHEN YEAR(o.order_purchase_timestamp) = 2018 THEN i.price ELSE 0 END)
       / SUM(CASE WHEN YEAR(o.order_purchase_timestamp) = 2017 THEN i.price ELSE 0 END)
       - 1), 1) AS growth_pct
FROM orders o
JOIN order_items i ON i.order_id = o.order_id
WHERE o.order_status = 'delivered'
  AND YEAR(o.order_purchase_timestamp) IN (2017, 2018)
  AND MONTH(o.order_purchase_timestamp) <= 8;
