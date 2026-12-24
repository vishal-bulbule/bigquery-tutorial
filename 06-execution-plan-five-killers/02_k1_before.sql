SELECT *
FROM cafe_opt.posts_part
WHERE FORMAT_TIMESTAMP('%Y-%m', creation_date) = '2022-06'
LIMIT 50
