-- TechTrapture Cafe: two years of daily cold brew sales for three US stores (generated, so you can rerun it anywhere)
CREATE OR REPLACE TABLE cafe_ml.daily_cold_brew AS
SELECT
  store,
  d AS sale_date,
  CAST(ROUND(
      base
    * (1 + 0.15 * DATE_DIFF(d, DATE '2024-11-01', DAY) / 365)                          -- the business grows
    * (1 + 0.35 * SIN(2 * ACOS(-1) * (EXTRACT(DAYOFYEAR FROM d) - 110) / 365))         -- summer is cold brew season
    * IF(EXTRACT(DAYOFWEEK FROM d) IN (1, 7), 1.25, 1.0)                               -- weekends are busier
    * IF(FORMAT_DATE('%m-%d', d) IN ('12-25', '01-01'), 0.4, 1.0)                     -- holidays are quiet
    * (1 + 0.16 * (MOD(ABS(FARM_FINGERPRINT(CONCAT(store, CAST(d AS STRING)))), 1000) / 1000 - 0.5))  -- daily noise
  ) AS INT64) AS cups
FROM UNNEST(GENERATE_DATE_ARRAY('2024-11-01', '2026-10-31')) AS d
CROSS JOIN UNNEST([
  STRUCT('Austin-Congress' AS store, 220 AS base),
  STRUCT('Seattle-Pike', 160),
  STRUCT('NewYork-SoHo', 300)
]);
