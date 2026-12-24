SELECT wiki, hr, total_views, approx_pages
FROM cafe_accel.mv_hourly_wiki
WHERE total_views > 50000
ORDER BY total_views DESC
LIMIT 25  