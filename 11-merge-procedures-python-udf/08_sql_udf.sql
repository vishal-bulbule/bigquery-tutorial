CREATE OR REPLACE FUNCTION cafe_elt.order_tier(amount FLOAT64) AS (IF(amount >= 500, 'HIGH_VALUE', 'STANDARD'));
SELECT order_id, amount, cafe_elt.order_tier(amount) AS tier
FROM cafe_elt.orders_fact
WHERE event_date = CURRENT_DATE() AND order_id IN ('ord-500', 'ord-999999')
