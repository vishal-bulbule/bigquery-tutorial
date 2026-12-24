SELECT datehour, wiki, trace_log
FROM cafe_accel.wiki_logs
WHERE SEARCH(trace_log, '`trace-9812-tt`')
