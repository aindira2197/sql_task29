CREATE TABLE students (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    age INT,
    score DECIMAL(5, 2)
);

INSERT INTO students (id, name, age, score) 
VALUES 
(1, 'John', 20, 85.50),
(2, 'Alice', 22, 90.00),
(3, 'Bob', 21, 78.20),
(4, 'Eve', 20, 92.10),
(5, 'Mike', 21, 88.00),
(6, 'Emma', 22, 76.50),
(7, 'David', 20, 95.00),
(8, 'Sophia', 21, 89.20),
(9, 'Oliver', 22, 91.50),
(10, 'Isabella', 20, 82.10);

CREATE TABLE subjects (
    id INT PRIMARY KEY,
    name VARCHAR(255)
);

INSERT INTO subjects (id, name) 
VALUES 
(1, 'Math'),
(2, 'Science'),
(3, 'English'),
(4, 'History'),
(5, 'Geography');

CREATE TABLE scores (
    id INT PRIMARY KEY,
    student_id INT,
    subject_id INT,
    score DECIMAL(5, 2),
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (subject_id) REFERENCES subjects(id)
);

INSERT INTO scores (id, student_id, subject_id, score) 
VALUES 
(1, 1, 1, 85.50),
(2, 1, 2, 90.00),
(3, 1, 3, 78.20),
(4, 2, 1, 92.10),
(5, 2, 2, 88.00),
(6, 2, 3, 76.50),
(7, 3, 1, 95.00),
(8, 3, 2, 89.20),
(9, 3, 3, 91.50),
(10, 4, 1, 82.10),
(11, 4, 2, 85.50),
(12, 4, 3, 90.00),
(13, 5, 1, 78.20),
(14, 5, 2, 92.10),
(15, 5, 3, 88.00),
(16, 6, 1, 76.50),
(17, 6, 2, 95.00),
(18, 6, 3, 89.20),
(19, 7, 1, 91.50),
(20, 7, 2, 82.10),
(21, 7, 3, 85.50),
(22, 8, 1, 90.00),
(23, 8, 2, 78.20),
(24, 8, 3, 92.10),
(25, 9, 1, 88.00),
(26, 9, 2, 76.50),
(27, 9, 3, 95.00),
(28, 10, 1, 89.20),
(29, 10, 2, 91.50),
(30, 10, 3, 82.10);

SELECT 
    s.name, 
    s.age, 
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY sc.score) 
    OVER (PARTITION BY s.id) AS median_score,
    PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY sc.score) 
    OVER (PARTITION BY s.id) AS q1,
    PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY sc.score) 
    OVER (PARTITION BY s.id) AS q3
FROM 
    students s
JOIN 
    scores sc ON s.id = sc.student_id
GROUP BY 
    s.name, s.age, s.id;