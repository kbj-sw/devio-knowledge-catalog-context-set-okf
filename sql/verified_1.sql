SELECT
  SUM(o.amount_jpy) * 100 / 110 AS net_sales_jpy
FROM `your-project-id.kc_context_demo.orders` AS o
JOIN `your-project-id.kc_context_demo.customers` AS c
  ON o.customer_id = c.customer_id
WHERE o.status = 'completed'
  AND o.is_test = FALSE
  AND c.is_internal = FALSE
  AND DATE(o.order_ts, 'Asia/Tokyo') BETWEEN '2026-11-01' AND '2026-11-30'
