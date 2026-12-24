SELECT id, owner_user_id, title, creation_date
FROM cafe_opt.posts_part
WHERE creation_date >= '2022-01-01' AND creation_date < '2023-01-01' AND owner_user_id IS NOT NULL
QUALIFY ROW_NUMBER() OVER (PARTITION BY owner_user_id ORDER BY creation_date DESC, id DESC) = 1
