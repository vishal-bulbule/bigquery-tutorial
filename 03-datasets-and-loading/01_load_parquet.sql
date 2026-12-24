LOAD DATA OVERWRITE cafe_load.orders_parquet
FROM FILES (
  format = 'PARQUET',
  uris = ['gs://<project-id>-bq-ep03-load/raw/orders_*.parquet']
)
