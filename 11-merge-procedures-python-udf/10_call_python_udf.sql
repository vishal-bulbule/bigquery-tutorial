SELECT order_id, amount, cafe_elt.normalize_order_tag(order_id, amount) AS validated_tag
FROM cafe_elt.orders_fact
WHERE event_date = CURRENT_DATE() AND order_id IN ('ord-500', 'ord-999999')
ORDER BY order_id
