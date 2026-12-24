SELECT wiki, APPROX_COUNT_DISTINCT(title) AS approx_unique_pages
FROM `bigquery-public-data.wikipedia.pageviews_2023`
WHERE datehour >= '2023-05-15 14:00:00' AND datehour < '2023-05-15 20:00:00'
GROUP BY wiki ORDER BY approx_unique_pages DESC LIMIT 10
