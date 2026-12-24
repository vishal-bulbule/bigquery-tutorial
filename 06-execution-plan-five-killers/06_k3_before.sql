SELECT wiki, COUNT(DISTINCT title) AS exact_unique_pages
FROM `bigquery-public-data.wikipedia.pageviews_2023`
WHERE datehour >= '2023-05-15 14:00:00' AND datehour < '2023-05-15 20:00:00'
GROUP BY wiki ORDER BY exact_unique_pages DESC LIMIT 10
