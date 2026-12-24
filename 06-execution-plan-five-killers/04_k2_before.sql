WITH users_posts AS (
  SELECT c.user_id, c.id, u.display_name, u.reputation
  FROM `bigquery-public-data.stackoverflow.comments` AS c
  JOIN `bigquery-public-data.stackoverflow.users` AS u ON c.user_id = u.id
)
SELECT user_id, ANY_VALUE(display_name) AS display_name, ANY_VALUE(reputation) AS reputation, COUNT(id) AS comments_count
FROM users_posts
GROUP BY user_id
ORDER BY comments_count DESC
LIMIT 20   