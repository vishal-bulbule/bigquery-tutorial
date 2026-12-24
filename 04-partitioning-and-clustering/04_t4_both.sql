CREATE OR REPLACE TABLE cafe_perf.t4_part_clust
PARTITION BY TIMESTAMP_TRUNC(datehour, HOUR)
CLUSTER BY wiki, title
OPTIONS (require_partition_filter = TRUE) AS
SELECT * FROM cafe_perf.t1_raw
