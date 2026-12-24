SELECT 'prod' AS table_name, COUNT(*) AS orders FROM cafe_recovery.orders
UNION ALL
SELECT 'dev', COUNT(*) FROM cafe_recovery.orders_dev
