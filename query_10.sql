SELECT 
    s.full_name
FROM students s
WHERE NOT EXISTS (
    SELECT 1
    FROM grades g
    WHERE g.student_id = s.id AND g.grade < 5
);