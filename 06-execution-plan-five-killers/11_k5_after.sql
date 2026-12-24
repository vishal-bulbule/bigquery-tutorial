WITH top_posts AS (
  SELECT id, title, view_count FROM cafe_opt.posts_part
  WHERE creation_date >= '2020-01-01'
  ORDER BY view_count DESC LIMIT 10
)
SELECT id, title, view_count, DENSE_RANK() OVER (ORDER BY view_count DESC) AS popularity_rank
FROM top_posts
ORDER BY popularity_rank ASC
