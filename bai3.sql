DROP TABLE IF EXISTS Subject;

CREATE TABLE Subject (
    subject_id INT PRIMARY KEY,
    subject_name VARCHAR(100) NOT NULL,
    credit INT CHECK (credit > 0)
);

INSERT INTO Subject (subject_id, subject_name, credit)
VALUES
(1, 'Database Fundamentals', 3),
(2, 'SQL Basic', 2),
(3, 'Web Programming', 3);

SELECT *
FROM Subject;

-- Cập nhật số tín chỉ cho môn học có subject_id = 2
UPDATE Subject
SET credit = 3
WHERE subject_id = 2;

-- Đổi tên môn học có subject_id = 3
UPDATE Subject
SET subject_name = 'CSDL'
WHERE subject_id = 3;

-- Kiểm tra lại dữ liệu sau khi cập nhật
SELECT *
FROM Subject;
