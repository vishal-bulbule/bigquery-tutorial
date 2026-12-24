WITH top_commenters AS (
  SELECT user_id, COUNT(id) AS comments_count
  FROM `bigquery-public-data.stackoverflow.comments`
  WHERE user_id IS NOT NULL
  GROUP BY user_id
  ORDER BY comments_count DESC
  LIMIT 20
)
SELECT u.id AS user_id, u.display_name, u.reputation, tc.comments_count
FROM `bigquery-public-data.stackoverflow.users` AS u
INNER JOIN top_commenters AS tc ON u.id = tc.user_id
ORDER BY tc.comments_count DESC
