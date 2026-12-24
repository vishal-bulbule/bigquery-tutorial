SELECT feedback_id, store,
  AI.GENERATE(
    ('Read this cafe customer feedback and fill in the fields: ', comment),
    endpoint => 'gemini-2.5-flash',
    output_schema => 'sentiment STRING, topic STRING, wants_refund BOOL, next_action STRING'
  ).* EXCEPT (full_response, status)
FROM cafe_genai.customer_feedback
ORDER BY feedback_id;
