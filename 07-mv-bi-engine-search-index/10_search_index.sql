CREATE SEARCH INDEX idx_wiki_logs
ON cafe_accel.wiki_logs(ALL COLUMNS)
OPTIONS (analyzer = 'LOG_ANALYZER')
