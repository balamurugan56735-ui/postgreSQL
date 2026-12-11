SELECT * FROM students;

SELECT * FROM courses;

SELECT * FROM enrolments;
CREATE VIEW student_results AS
SELECT
    s.student_id,
    s.name,
    c.course_name,
    e.marks
FROM students s
JOIN enrolments e
    ON s.student_id = e.student_id
JOIN courses c
    ON e.course_id = c.course_id;
SELECT * FROM student_results;