
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public';


SELECT table_name, column_name, data_type
FROM information_schema.columns
WHERE table_schema = 'public'
ORDER BY table_name, ordinal_position;


SELECT 'students' AS table, COUNT(*) FROM students
UNION ALL
SELECT 'grades', COUNT(*) FROM grades
UNION ALL
SELECT 'groups', COUNT(*) FROM groups
UNION ALL
SELECT 'subjects', COUNT(*) FROM subjects
UNION ALL
SELECT 'teachers', COUNT(*) FROM teachers;