SELECT 
    s.full_name AS student_name,
    sub.name AS subject_name,
    ROUND(AVG(g.grade), 2) AS average_grade
FROM students s
JOIN grades g ON s.id = g.student_id
JOIN subjects sub ON g.subject_id = sub.id
WHERE sub.name = 'Subject 3'
GROUP BY s.id, sub.name
ORDER BY average_grade DESC
LIMIT 1;