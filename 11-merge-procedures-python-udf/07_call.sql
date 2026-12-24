DECLARE out_rows INT64;
CALL cafe_elt.sp_upsert_orders(3, out_rows);
SELECT out_rows AS rows_processed_by_procedure
