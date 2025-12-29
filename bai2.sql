DROP TABLE IF EXISTS Student;

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    email VARCHAR(100) UNIQUE
);

INSERT INTO Student (student_id, full_name, date_of_birth, email)
VALUES
(1, 'Nguyen Van An', '2002-05-10', 'an.nguyen@gmail.com'),
(2, 'Tran Thi Binh', '2001-11-22', 'binh.tran@gmail.com'),
(3, 'Le Minh Chau', '2002-03-15', 'chau.le@gmail.com');

SELECT *
FROM Student;

SELECT student_id, full_name
FROM Student;

UPDATE Student
SET email = 'an.nguyen02@gmail.com'
WHERE student_id = 1;

UPDATE Student
SET email = 'chau.le02@gmail.com'
WHERE student_id = 3;

UPDATE Student
SET date_of_birth = '2001-12-01'
WHERE student_id = 2;

DELETE FROM Student
WHERE student_id = 5;

SELECT *
FROM Student;
