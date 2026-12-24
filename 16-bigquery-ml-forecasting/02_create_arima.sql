CREATE OR REPLACE MODEL cafe_ml.cold_brew_arima
OPTIONS (
  model_type = 'ARIMA_PLUS',
  time_series_timestamp_col = 'sale_date',
  time_series_data_col = 'cups',
  time_series_id_col = 'store',
  holiday_region = 'US'
) AS
SELECT store, sale_date, cups
FROM cafe_ml.daily_cold_brew
WHERE sale_date < '2026-10-18';
