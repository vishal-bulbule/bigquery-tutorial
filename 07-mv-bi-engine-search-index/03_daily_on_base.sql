SELECT TIMESTAMP_TRUNC(datehour, HOUR) AS hr, wiki, SUM(views) AS total_views
FROM cafe_accel.wiki_logs
WHERE wiki IN ('en', 'hi', 'ja')
GROUP BY hr, wiki
ORDER BY total_views DESC
LIMIT 10
