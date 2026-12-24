WITH latest_ts AS (
  SELECT owner_user_id, MAX(creation_date) AS max_ts
  FROM cafe_opt.posts_part
  WHERE creation_date >= '2022-01-01' AND creation_date < '2023-01-01' AND owner_user_id IS NOT NULL
  GROUP BY owner_user_id
)
SELECT p.id, p.owner_user_id, p.title, p.creation_date
FROM cafe_opt.posts_part AS p
INNER JOIN latest_ts AS l ON p.owner_user_id = l.owner_user_id AND p.creation_date = l.max_ts
WHERE p.creation_date >= '2022-01-01' AND p.creation_date < '2023-01-01'
