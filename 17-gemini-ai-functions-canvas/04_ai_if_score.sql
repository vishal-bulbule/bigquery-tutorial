SELECT feedback_id, store, comment,
  AI.SCORE(('Rate from 1 to 10 how urgently the store manager must act: ', comment)) AS urgency
FROM cafe_genai.customer_feedback
WHERE AI.IF(('This customer is asking for money back: ', comment))
ORDER BY urgency DESC;
