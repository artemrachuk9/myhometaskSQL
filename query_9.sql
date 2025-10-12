SELECT 
    gr.name AS group_name,
    MAX(g.grade) AS highest_grade
FROM grades g
JOIN students s ON g.student_id = s.id
JOIN groups gr ON s.group_id = gr.id
GROUP BY gr.name;