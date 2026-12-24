SELECT item, SUM(qty) AS cups
FROM cafe_slots.orders
GROUP BY item
ORDER BY cups DESC
