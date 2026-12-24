CREATE SNAPSHOT TABLE cafe_recovery.orders_snap
CLONE cafe_recovery.orders
OPTIONS (expiration_timestamp = TIMESTAMP_ADD(CURRENT_TIMESTAMP(), INTERVAL 30 DAY))
