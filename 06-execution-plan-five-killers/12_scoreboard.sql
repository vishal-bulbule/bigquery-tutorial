SELECT creation_time,
  SUBSTR(REGEXP_REPLACE(query, r'\s+', ' '), 1, 60) AS query_snippet,
  ROUND(total_bytes_billed / POW(1024, 2), 1) AS mb_billed,
  total_slot_ms,
  TIMESTAMP_DIFF(end_time, start_time, MILLISECOND) AS elapsed_ms
FROM `<project-id>`.`region-us`.INFORMATION_SCHEMA.JOBS_BY_PROJECT
WHERE creation_time >= TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 60 MINUTE)
  AND job_type = 'QUERY' AND state = 'DONE'
ORDER BY creation_time DESC
LIMIT 12
