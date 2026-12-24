SELECT id, title, owner_user_id, view_count, creation_date
FROM cafe_opt.posts_part
WHERE creation_date >= '2022-06-01'
  AND creation_date <  '2022-07-01'
LIMIT 50
