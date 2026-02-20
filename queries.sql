SELECT * FROM Students;

SELECT Students.name, Courses.course_name, Marks.marks
FROM Marks
JOIN Students ON Marks.student_id = Students.Students_id
JOIN Courses ON Marks.course_id = Courses.course_id;

SELECT Students.name, AVG(Marks.marks) AS average_marks
FROM Marks
JOIN Students ON Marks.student_id = Students.Students_id
GROUP BY Students.name;

SELECT Students.name, AVG(Marks.marks) AS avg_marks
FROM Marks
JOIN Students ON Marks.student_id = Students.Students_id
GROUP BY Students.name
ORDER BY avg_marks DESC
LIMIT 1;