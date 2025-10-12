SELECT 
    sub.name,
    COUNT(DISTINCT sub.teacher_id) AS teacher_count
FROM subjects sub
GROUP BY sub.name
HAVING COUNT(DISTINCT sub.teacher_id) > 1;