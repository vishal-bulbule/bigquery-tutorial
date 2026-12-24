CREATE OR REPLACE TABLE cafe_perf.t3_clust
CLUSTER BY wiki, title AS
SELECT * FROM cafe_perf.t1_raw
