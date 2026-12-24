SELECT store, DATE(forecast_timestamp) AS day, ROUND(forecast_value) AS cups,
  ROUND(prediction_interval_lower_bound) AS low, ROUND(prediction_interval_upper_bound) AS high
FROM ML.FORECAST(MODEL cafe_ml.cold_brew_arima, STRUCT(14 AS horizon, 0.9 AS confidence_level))
ORDER BY store, day;
