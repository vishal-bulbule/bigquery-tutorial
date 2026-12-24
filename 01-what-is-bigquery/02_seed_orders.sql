CREATE TABLE cafe_analytics.orders AS
SELECT
  1000 + n AS order_id,
  DATE_SUB(CURRENT_DATE(), INTERVAL MOD(n, 30) DAY) AS order_date,
  ['Pune', 'Mumbai', 'Austin', 'New York', 'London'][OFFSET(MOD(n, 5))] AS store,
  ['Masala Chai', 'Cold Brew', 'Espresso', 'Masala Chai', 'Paneer Sandwich', 'Cold Brew', 'Matcha Latte'][OFFSET(MOD(n, 7))] AS item,
  [3.50, 4.75, 2.90, 3.50, 6.40, 4.75, 5.20][OFFSET(MOD(n, 7))] AS price_usd
FROM UNNEST(GENERATE_ARRAY(1, 5000)) AS n;
