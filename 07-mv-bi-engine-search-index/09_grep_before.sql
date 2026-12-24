SELECT datehour, wiki, trace_log
FROM cafe_accel.wiki_logs
WHERE REGEXP_CONTAINS(trace_log, r'trace-9812-tt')
