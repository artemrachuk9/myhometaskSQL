SELECT 
    s.full_name,
    g.grade,
    sub.name AS subject
FROM grades g
JOIN students s ON g.student_id = s.id
JOIN subjects sub ON g.subject_id = sub.id
WHERE g.grade < 4
ORDER BY g.grade ASC;