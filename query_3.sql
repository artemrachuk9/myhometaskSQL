SELECT 
    gr.name AS group_name,
    sub.name AS subject_name,
    ROUND(AVG(g.grade), 2) AS average_grade
FROM grades g
JOIN students s ON g.student_id = s.id
JOIN groups gr ON s.group_id = gr.id
JOIN subjects sub ON g.subject_id = sub.id
WHERE sub.name = 'Subject 4'
GROUP BY gr.id, sub.name
ORDER BY average_grade DESC;


