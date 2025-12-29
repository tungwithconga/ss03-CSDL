DROP TABLE IF EXISTS Enrollment;

CREATE TABLE Enrollment (
    student_id INT,
    subject_id INT,
    enroll_date DATE NOT NULL,

    PRIMARY KEY (student_id, subject_id),

    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (subject_id) REFERENCES Subject(subject_id)
);


INSERT INTO Enrollment (student_id, subject_id, enroll_date)
VALUES
(1, 1, '2024-01-10'),
(1, 2, '2024-01-11'),
(2, 3, '2024-01-12');

SELECT *
FROM Enrollment;

SELECT *
FROM Enrollment
WHERE student_id = 1;