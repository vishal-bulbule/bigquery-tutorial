LOAD DATA INTO cafe_load.raw_events (
  event_id STRING,
  event_ts TIMESTAMP,
  payload JSON
)
FROM FILES (
  format = 'JSON',
  uris = ['gs://<project-id>-bq-ep03-load/raw/events.jsonl']
)
