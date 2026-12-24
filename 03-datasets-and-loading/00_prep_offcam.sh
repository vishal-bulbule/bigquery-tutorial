# OFF CAMERA prep for ep03 (run by the take's offcam_cmd, never on screen). Creates one US multi-region bucket and three tiny files.
set -e
gcloud storage buckets create gs://<project-id>-bq-ep03-load --project=<project-id> --location=US --uniform-bucket-level-access --public-access-prevention || true
printf 'order_id,order_date,amount\no1,2026-11-20,5.50\no2,2026-11-20,N/A\no3,2026-11-21,8.90\n' > /tmp/bq-ep03-orders_bad.csv
printf '{"event_id":"e1","event_ts":"2026-11-21T09:00:00Z","payload":{"store":"Pune-Camp","device":{"os":"android"}}}\n{"event_id":"e2","event_ts":"2026-11-21T09:05:00Z","payload":{"store":"Austin-Congress","device":{"os":"ios"},"new_field":"added later"}}\n' > /tmp/bq-ep03-events.jsonl
gcloud storage cp /tmp/bq-ep03-orders_bad.csv gs://<project-id>-bq-ep03-load/raw/orders_bad.csv
gcloud storage cp /tmp/bq-ep03-events.jsonl gs://<project-id>-bq-ep03-load/raw/events.jsonl
# Parquet: exported by BigQuery itself so no local tooling is needed (tiny query, cents at most)
bq --project_id=<project-id> query --use_legacy_sql=false "EXPORT DATA OPTIONS(uri='gs://<project-id>-bq-ep03-load/raw/orders_*.parquet', format='PARQUET', overwrite=true) AS SELECT CONCAT('o', CAST(n AS STRING)) AS order_id, DATE_SUB(CURRENT_DATE(), INTERVAL MOD(n, 30) DAY) AS order_date, ROUND(3.5 + MOD(n * 37, 900) / 100, 2) AS amount FROM UNNEST(GENERATE_ARRAY(1, 10000)) AS n"
