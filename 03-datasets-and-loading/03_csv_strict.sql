LOAD DATA OVERWRITE cafe_load.orders_csv (
  order_id STRING,
  order_date DATE,
  amount NUMERIC
)
FROM FILES (
  format = 'CSV',
  skip_leading_rows = 1,
  uris = ['gs://<project-id>-bq-ep03-load/raw/orders_bad.csv']
)
