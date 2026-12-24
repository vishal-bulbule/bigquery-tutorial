SELECT store, DATE(forecast_timestamp) AS day, ROUND(forecast_value) AS cups
FROM AI.FORECAST(
  (SELECT * FROM cafe_ml.daily_cold_brew WHERE sale_date < '2026-10-18'),
  data_col => 'cups', timestamp_col => 'sale_date', id_cols => ['store'],
  model => 'TimesFM 2.5', horizon => 14)
ORDER BY store, day;
