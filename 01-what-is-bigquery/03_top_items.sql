SELECT item, COUNT(*) AS orders, ROUND(SUM(price_usd), 2) AS revenue_usd
FROM cafe_analytics.orders
GROUP BY item
ORDER BY revenue_usd DESC
