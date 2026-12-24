SELECT wiki, COUNT(*) AS matching_rows, SUM(views) AS total_views
FROM cafe_perf.t4_part_clust
WHERE datehour >= '2023-05-15 14:00:00'
  AND datehour <  '2023-05-15 15:00:00'
  AND wiki = 'en'
  AND title LIKE 'Taj%'
GROUP BY wiki
