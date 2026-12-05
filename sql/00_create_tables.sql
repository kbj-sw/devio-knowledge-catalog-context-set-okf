-- 検証用の小さな EC データ（asia-northeast1 の kc_context_demo データセット）
CREATE OR REPLACE TABLE `your-project-id.kc_context_demo.customers` (
  customer_id STRING,
  signup_date DATE,
  plan STRING,
  is_internal BOOL
) AS
SELECT * FROM UNNEST([
  STRUCT('C001' AS customer_id, DATE '2026-04-01' AS signup_date, 'premium' AS plan, FALSE AS is_internal),
  ('C002', DATE '2026-05-10', 'free', FALSE),
  ('C003', DATE '2026-06-15', 'premium', FALSE),
  ('C004', DATE '2026-07-20', 'free', FALSE),
  ('C005', DATE '2026-08-01', 'premium', TRUE),
  ('C006', DATE '2026-09-05', 'free', FALSE)
]);

CREATE OR REPLACE TABLE `your-project-id.kc_context_demo.orders` (
  order_id STRING,
  customer_id STRING,
  order_ts TIMESTAMP,
  status STRING,
  amount_jpy INT64,
  is_test BOOL
) AS
SELECT * FROM UNNEST([
  STRUCT('O001' AS order_id, 'C001' AS customer_id, TIMESTAMP '2026-10-31 16:30:00+00' AS order_ts, 'completed' AS status, 11000 AS amount_jpy, FALSE AS is_test),
  ('O002', 'C001', TIMESTAMP '2026-11-05 03:00:00+00', 'completed', 5500, FALSE),
  ('O003', 'C002', TIMESTAMP '2026-11-08 10:00:00+00', 'completed', 3300, FALSE),
  ('O004', 'C002', TIMESTAMP '2026-11-12 09:00:00+00', 'cancelled', 2200, FALSE),
  ('O005', 'C003', TIMESTAMP '2026-11-15 01:00:00+00', 'completed', 8800, FALSE),
  ('O006', 'C003', TIMESTAMP '2026-11-20 12:00:00+00', 'refunded', 4400, FALSE),
  ('O007', 'C004', TIMESTAMP '2026-11-22 06:00:00+00', 'completed', 6600, FALSE),
  ('O008', 'C005', TIMESTAMP '2026-11-10 02:00:00+00', 'completed', 22000, FALSE),
  ('O009', 'C006', TIMESTAMP '2026-11-18 05:00:00+00', 'completed', 99000, TRUE),
  ('O010', 'C004', TIMESTAMP '2026-11-30 16:00:00+00', 'completed', 7700, FALSE),
  ('O011', 'C002', TIMESTAMP '2026-11-25 08:00:00+00', 'completed', 2200, FALSE),
  ('O012', 'C001', TIMESTAMP '2026-12-02 04:00:00+00', 'completed', 3300, FALSE),
  ('O013', 'C003', TIMESTAMP '2026-10-20 04:00:00+00', 'completed', 5500, FALSE)
]);
