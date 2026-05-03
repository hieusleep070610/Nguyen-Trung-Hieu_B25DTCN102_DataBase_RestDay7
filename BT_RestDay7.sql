USE edu_pro;
-- 1
SELECT * FROM students
WHERE date_of_birth > (
    SELECT date_of_birth
    FROM students
    WHERE student_id = 1
);
-- 3
SELECT * FROM students s
JOIN enrollments e ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;