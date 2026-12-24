CREATE OR REPLACE TABLE cafe_accel.wiki_logs
PARTITION BY DATE(datehour) AS
SELECT
  datehour, wiki, title, views,
  IF(MOD(FARM_FINGERPRINT(CONCAT(wiki, title, CAST(datehour AS STRING))), 5000000) = 0,
     'level=ERROR trace_id=trace-9812-tt ip=203.0.113.42 msg=timeout',
     CONCAT('level=INFO wiki=', wiki, ' status=200')) AS trace_log
FROM `bigquery-public-data.wikipedia.pageviews_2023`
WHERE datehour >= '2023-05-15' AND datehour < '2023-05-16'
