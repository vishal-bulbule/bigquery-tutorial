DECLARE lookback_cutoff DATE DEFAULT DATE_SUB(CURRENT_DATE(), INTERVAL 3 DAY);
DECLARE rows_affected INT64 DEFAULT 0;
CREATE TEMP TABLE clean_stage AS
SELECT * FROM cafe_elt.orders_staging WHERE event_date >= lookback_cutoff
QUALIFY ROW_NUMBER() OVER (PARTITION BY order_id ORDER BY updated_at DESC) = 1;
CREATE TABLE IF NOT EXISTS cafe_elt.pipeline_audit (run_ts TIMESTAMP, rows_merged INT64, status STRING);
BEGIN
  BEGIN TRANSACTION;
  MERGE INTO cafe_elt.orders_fact AS T USING clean_stage AS S
  ON T.order_id = S.order_id AND T.event_date >= lookback_cutoff
  WHEN MATCHED AND T.updated_at < S.updated_at THEN
    UPDATE SET order_status = S.order_status, amount = S.amount, updated_at = S.updated_at
  WHEN NOT MATCHED THEN INSERT ROW;
  SET rows_affected = @@row_count;
  INSERT INTO cafe_elt.pipeline_audit VALUES (CURRENT_TIMESTAMP(), rows_affected, 'SUCCESS');
  COMMIT TRANSACTION;
EXCEPTION WHEN ERROR THEN
  ROLLBACK TRANSACTION;
  INSERT INTO cafe_elt.pipeline_audit VALUES (CURRENT_TIMESTAMP(), 0, CONCAT('FAILED: ', @@error.message));
  RAISE USING MESSAGE = @@error.message;
END;
SELECT * FROM cafe_elt.pipeline_audit ORDER BY run_ts DESC
