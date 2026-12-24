LOAD DATA OVERWRITE cafe_load.orders_csv_raw (
  order_id STRING,
  order_date STRING,
  amount_raw STRING
)
FROM FILES (
  format = 'CSV',
  skip_leading_rows = 1,
  uris = ['gs://<project-id>-bq-ep03-load/raw/orders_bad.csv']
)
