INSERT INTO Student (student_id, full_name, date_of_birth, email)
VALUES (4, 'Phan Minh Khoa', '2002-09-12', 'khoa.phan@gmail.com');

INSERT INTO Enrollment (student_id, subject_id, enroll_date)
VALUES
(4, 1, '2024-02-01'),
(4, 2, '2024-02-01');

INSERT INTO Score (student_id, subject_id, mid_score, final_score)
VALUES
(4, 1, 7.00, 8.00),
(4, 2, 6.50, 7.50);

UPDATE Score
SET final_score = 8.50
WHERE student_id = 4 AND subject_id = 2;

DELETE FROM Enrollment
WHERE student_id = 4 AND subject_id = 2;

SELECT s.student_id, s.full_name, sc.subject_id, sc.mid_score, sc.final_score
FROM Student s
JOIN Score sc ON s.student_id = sc.student_id;