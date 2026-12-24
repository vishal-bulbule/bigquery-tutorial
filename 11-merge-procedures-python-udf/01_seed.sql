CREATE OR REPLACE TABLE cafe_elt.orders_fact
PARTITION BY event_date CLUSTER BY customer_id AS
SELECT
  CONCAT('ord-', CAST(day_offset * 1000 + seq AS STRING)) AS order_id,
  DATE_SUB(CURRENT_DATE(), INTERVAL day_offset DAY) AS event_date,
  CONCAT('cust-', CAST(MOD(seq, 200) AS STRING)) AS customer_id,
  'CREATED' AS order_status,
  ROUND(50 + (seq * 1.25), 2) AS amount,
  TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL day_offset DAY) AS updated_at,
  'seed' AS payload_note
FROM UNNEST(GENERATE_ARRAY(0, 364)) AS day_offset, UNNEST(GENERATE_ARRAY(1, 1000)) AS seq;

CREATE OR REPLACE TABLE cafe_elt.orders_staging AS
SELECT 'ord-500' AS order_id, CURRENT_DATE() AS event_date, 'cust-100' AS customer_id, 'PAID' AS order_status, 675.00 AS amount, TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 5 MINUTE) AS updated_at, 'first try' AS payload_note
UNION ALL SELECT 'ord-500', CURRENT_DATE(), 'cust-100', 'SHIPPED', 675.00, CURRENT_TIMESTAMP(), 'latest state'
UNION ALL SELECT 'ord-999999', CURRENT_DATE(), 'cust-42', 'CREATED', 199.00, CURRENT_TIMESTAMP(), 'new order'
