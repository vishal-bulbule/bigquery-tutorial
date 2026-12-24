CREATE OR REPLACE TABLE cafe_perf.t1_raw AS
SELECT datehour, wiki, title, views
FROM `bigquery-public-data.wikipedia.pageviews_2023`
WHERE datehour >= '2023-05-15 00:00:00'
  AND datehour <  '2023-05-16 00:00:00'
