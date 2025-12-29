DROP TABLE IF EXISTS Score;

CREATE TABLE Score (
    student_id INT,
    subject_id INT,
    mid_score DECIMAL(4,2) NOT NULL,
    final_score DECIMAL(4,2) NOT NULL,
    PRIMARY KEY (student_id, subject_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (subject_id) REFERENCES Subject(subject_id),
    CHECK (mid_score BETWEEN 0 AND 10),
    CHECK (final_score BETWEEN 0 AND 10)
);

INSERT INTO Score (student_id, subject_id, mid_score, final_score)
VALUES
(1, 1, 7.50, 8.00),
(1, 2, 6.00, 7.50),
(2, 3, 8.00, 8.50);

UPDATE Score
SET final_score = 9.00
WHERE student_id = 1 AND subject_id = 1;

SELECT *
FROM Score;

SELECT *
FROM Score
WHERE final_score >= 8;
