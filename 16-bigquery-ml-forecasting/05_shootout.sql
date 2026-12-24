-- Which forecast was closer? Score both against the 14 days we held back.
WITH actual AS (
  SELECT store, sale_date AS day, cups FROM cafe_ml.daily_cold_brew WHERE sale_date >= '2026-10-18'
), arima AS (
  SELECT store, DATE(forecast_timestamp) AS day, forecast_value AS arima_cups
  FROM ML.FORECAST(MODEL cafe_ml.cold_brew_arima, STRUCT(14 AS horizon))
), timesfm AS (
  SELECT store, DATE(forecast_timestamp) AS day, forecast_value AS timesfm_cups
  FROM AI.FORECAST(
    (SELECT * FROM cafe_ml.daily_cold_brew WHERE sale_date < '2026-10-18'),
    data_col => 'cups', timestamp_col => 'sale_date', id_cols => ['store'],
    model => 'TimesFM 2.5', horizon => 14)
)
SELECT store,
  ROUND(100 * AVG(ABS(arima_cups - cups) / cups), 1) AS arima_error_pct,
  ROUND(100 * AVG(ABS(timesfm_cups - cups) / cups), 1) AS timesfm_error_pct
FROM actual JOIN arima USING (store, day) JOIN timesfm USING (store, day)
GROUP BY store
ORDER BY store;
