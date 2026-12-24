SELECT id, title, view_count, DENSE_RANK() OVER (ORDER BY view_count DESC) AS popularity_rank
FROM cafe_opt.posts_part
WHERE creation_date >= '2020-01-01'
ORDER BY popularity_rank ASC LIMIT 10
