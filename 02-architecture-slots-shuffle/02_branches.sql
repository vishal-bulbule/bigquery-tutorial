CREATE OR REPLACE TABLE cafe_slots.branches AS
SELECT 1 AS branch_id, 'Pune' AS city
UNION ALL SELECT 2, 'Mumbai'
UNION ALL SELECT 3, 'Bengaluru'
UNION ALL SELECT 4, 'Delhi'
UNION ALL SELECT 5, 'Hyderabad'
