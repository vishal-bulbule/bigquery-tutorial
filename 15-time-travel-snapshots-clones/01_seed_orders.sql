-- TechTrapture Cafe: today's orders from five stores (8 orders)
CREATE OR REPLACE TABLE cafe_recovery.orders AS
SELECT * FROM UNNEST([
  STRUCT('ORD-101' AS order_id, 'Masala Chai' AS item, 5.50 AS amount_usd, 'PAID' AS status, 'Mumbai-Bandra' AS store),
  STRUCT('ORD-102', 'Cold Brew', 6.25, 'PENDING', 'Austin-Congress'),
  STRUCT('ORD-103', 'Paneer Focaccia', 8.90, 'PAID', 'London-Soho'),
  STRUCT('ORD-104', 'Cardamom Espresso', 4.75, 'PAID', 'Bengaluru-Indira'),
  STRUCT('ORD-105', 'Cold Brew', 6.25, 'PAID', 'Seattle-Pike'),
  STRUCT('ORD-106', 'Masala Chai', 5.50, 'PENDING', 'Mumbai-Bandra'),
  STRUCT('ORD-107', 'Croissant', 3.80, 'PAID', 'Austin-Congress'),
  STRUCT('ORD-108', 'Oat Latte', 5.90, 'PAID', 'London-Soho')
])
