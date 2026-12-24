CREATE MATERIALIZED VIEW cafe_accel.mv_hourly_wiki
OPTIONS (enable_refresh = TRUE, refresh_interval_minutes = 30, max_staleness = INTERVAL '0-0 0 1:0:0' YEAR TO SECOND) AS
SELECT TIMESTAMP_TRUNC(datehour, HOUR) AS hr, wiki, SUM(views) AS total_views, APPROX_COUNT_DISTINCT(title) AS approx_pages
FROM cafe_accel.wiki_logs
GROUP BY hr, wiki
