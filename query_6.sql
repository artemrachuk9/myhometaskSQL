SELECT 
    g.name AS group_name,
    COUNT(s.id) AS student_count
FROM groups g
LEFT JOIN students s ON g.id = s.group_id
GROUP BY g.name
ORDER BY student_count DESC;