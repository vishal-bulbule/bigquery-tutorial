SELECT
  AI.CLASSIFY(comment, categories => ['Payment', 'App', 'Food and drink', 'Delivery', 'Praise']) AS bucket,
  COUNT(*) AS messages
FROM cafe_genai.customer_feedback
GROUP BY bucket
ORDER BY messages DESC;
