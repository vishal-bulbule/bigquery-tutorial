-- TechTrapture Cafe: raw POS orders as they land from the stores (500 orders over 5 days)
CREATE OR REPLACE TABLE cafe_df_raw.orders_raw AS
SELECT
  FORMAT('ORD-%05d', n) AS order_id,
  ['Austin', 'Seattle', 'New York', 'Mumbai', 'London'][OFFSET(MOD(n, 5))] AS store_city,
  TIMESTAMP_ADD(TIMESTAMP '2026-11-15 07:00:00', INTERVAL MOD(n * 7919, 5 * 24 * 60) MINUTE) AS order_ts,
  ROUND(3.5 + MOD(n * 37, 900) / 100, 2) AS amount_usd
FROM UNNEST(GENERATE_ARRAY(1, 500)) AS n;
