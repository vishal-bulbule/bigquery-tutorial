SELECT job_id,
  bi_engine_statistics.bi_engine_mode AS bi_mode,
  bi_engine_statistics.acceleration_mode AS acc_mode,
  bi_engine_statistics.bi_engine_reasons AS reasons,
  total_bytes_billed, total_slot_ms,
  TIMESTAMP_DIFF(end_time, start_time, MILLISECOND) AS elapsed_ms
FROM `<project-id>`.`region-us`.INFORMATION_SCHEMA.JOBS_BY_PROJECT
WHERE creation_time >= TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 10 MINUTE)
  AND job_type = 'QUERY' AND statement_type = 'SELECT'
ORDER BY creation_time DESC
LIMIT 5
