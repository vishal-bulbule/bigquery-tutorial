CREATE OR REPLACE TABLE cafe_opt.posts_part
PARTITION BY TIMESTAMP_TRUNC(creation_date, MONTH)
CLUSTER BY accepted_answer_id, owner_user_id AS
SELECT id, title, owner_user_id, accepted_answer_id, view_count, score, tags, creation_date
FROM `bigquery-public-data.stackoverflow.posts_questions`
