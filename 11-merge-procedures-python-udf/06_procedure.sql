CREATE OR REPLACE PROCEDURE cafe_elt.sp_upsert_orders(IN lookback_days INT64, OUT merged_count INT64)
BEGIN
  DECLARE cutoff DATE DEFAULT DATE_SUB(CURRENT_DATE(), INTERVAL lookback_days DAY);
  MERGE INTO cafe_elt.orders_fact AS T
  USING (
    SELECT * FROM cafe_elt.orders_staging WHERE event_date >= cutoff
    QUALIFY ROW_NUMBER() OVER (PARTITION BY order_id ORDER BY updated_at DESC) = 1
  ) AS S
  ON T.order_id = S.order_id AND T.event_date >= cutoff
  WHEN MATCHED AND T.updated_at < S.updated_at THEN
    UPDATE SET order_status = S.order_status, amount = S.amount, updated_at = S.updated_at
  WHEN NOT MATCHED THEN INSERT ROW;
  SET merged_count = @@row_count;
END
