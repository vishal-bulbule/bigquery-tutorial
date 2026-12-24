CREATE OR REPLACE TABLE cafe_perf.t2_part
PARTITION BY TIMESTAMP_TRUNC(datehour, HOUR)
OPTIONS (require_partition_filter = TRUE) AS
SELECT * FROM cafe_perf.t1_raw
