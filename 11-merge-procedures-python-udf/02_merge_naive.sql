MERGE INTO cafe_elt.orders_fact AS T
USING cafe_elt.orders_staging AS S ON T.order_id = S.order_id
WHEN MATCHED THEN UPDATE SET order_status = S.order_status, amount = S.amount, updated_at = S.updated_at
WHEN NOT MATCHED THEN INSERT ROW
