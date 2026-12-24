-- TechTrapture Cafe: this morning's customer feedback from the app (8 messages)
CREATE OR REPLACE TABLE cafe_genai.customer_feedback AS
SELECT * FROM UNNEST([
  STRUCT(101 AS feedback_id, 'Mumbai-Bandra' AS store, 'Charged twice on Apple Pay for two masala chais. Please refund the extra 11 dollars.' AS comment),
  STRUCT(102, 'Austin-Congress', 'The app freezes every time I tap Reorder on my cold brew.'),
  STRUCT(103, 'Bengaluru-Indira', 'Best cardamom espresso in town! Please add an oat milk subscription.'),
  STRUCT(104, 'London-Soho', 'Delivery arrived 45 minutes late and the latte was cold. I want the delivery fee back.'),
  STRUCT(105, 'Austin-Congress', 'Barista Maya remembered my order. Lovely team, lovely croissants.'),
  STRUCT(106, 'Seattle-Pike', 'Loyalty points from last week never showed up in the app.'),
  STRUCT(107, 'London-Soho', 'Found a hair in my sandwich. Not acceptable, I expect my money back.'),
  STRUCT(108, 'Mumbai-Bandra', 'Wifi password on the receipt does not work.')
]);
