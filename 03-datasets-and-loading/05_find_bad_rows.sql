SELECT order_id,
  SAFE_CAST(order_date AS DATE) AS order_date,
  SAFE_CAST(amount_raw AS NUMERIC) AS amount,
  amount_raw
FROM cafe_load.orders_csv_raw
WHERE SAFE_CAST(amount_raw AS NUMERIC) IS NULL
