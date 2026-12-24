SELECT order_id, order_status, amount, payload_note
FROM cafe_elt.orders_fact
WHERE event_date = CURRENT_DATE() AND order_id IN ('ord-500', 'ord-999999')
ORDER BY order_id
