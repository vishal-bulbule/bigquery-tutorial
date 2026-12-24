ALTER BI_CAPACITY `<project-id>.region-us.default`
SET OPTIONS (
  size_gb = 2,
  preferred_tables = ['<project-id>.cafe_accel.mv_hourly_wiki', '<project-id>.cafe_accel.wiki_logs']
)
