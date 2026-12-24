SELECT b.city, o.item, COUNT(*) AS orders,
ROUND(SUM(o.qty * o.price), 2) AS revenue,
RANK() OVER (PARTITION BY b.city ORDER BY SUM(o.qty * o.price) DESC) AS rank_in_city
FROM cafe_slots.orders AS o
JOIN cafe_slots.branches AS b USING (branch_id)
GROUP BY b.city, o.item
ORDER BY b.city, rank_in_city
