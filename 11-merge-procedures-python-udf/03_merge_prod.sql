MERGE INTO cafe_elt.orders_fact AS T
USING (
  SELECT * FROM cafe_elt.orders_staging
  WHERE event_date >= DATE_SUB(CURRENT_DATE(), INTERVAL 3 DAY)
  QUALIFY ROW_NUMBER() OVER (PARTITION BY order_id ORDER BY updated_at DESC) = 1
) AS S
ON T.order_id = S.order_id
   AND T.event_date >= DATE_SUB(CURRENT_DATE(), INTERVAL 3 DAY)
WHEN MATCHED AND T.updated_at < S.updated_at THEN
  UPDATE SET order_status = S.order_status, amount = S.amount, updated_at = S.updated_at, payload_note = S.payload_note
WHEN NOT MATCHED THEN INSERT ROW
