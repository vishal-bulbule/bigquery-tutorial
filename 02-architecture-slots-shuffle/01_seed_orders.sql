CREATE OR REPLACE TABLE cafe_slots.orders AS
SELECT
  n AS order_id,
  1 + MOD(n, 5) AS branch_id,
  ['Cloud Cappuccino', 'Serverless Latte', 'Cold Start Brew', 'Container Croissant', 'Data Donut'][OFFSET(k)] AS item,
  1 + MOD(n, 3) AS qty,
  [3.5, 4.0, 3.8, 2.9, 3.2][OFFSET(k)] AS price,
  TIMESTAMP_ADD(TIMESTAMP '2026-01-01', INTERVAL n SECOND) AS ordered_at
FROM (
  SELECT n,
    CASE WHEN MOD(n * 37, 100) < 34 THEN 0 WHEN MOD(n * 37, 100) < 59 THEN 1
         WHEN MOD(n * 37, 100) < 77 THEN 2 WHEN MOD(n * 37, 100) < 90 THEN 3 ELSE 4 END AS k
  FROM (
    SELECT a * 1000 + b AS n
    FROM UNNEST(GENERATE_ARRAY(0, 2999)) AS a, UNNEST(GENERATE_ARRAY(1, 1000)) AS b
  )
);
