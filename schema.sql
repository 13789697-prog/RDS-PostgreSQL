CREATE TABLE IF NOT EXISTS students (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    group_name VARCHAR(30) NOT NULL,
    score INTEGER CHECK (score BETWEEN 0 AND 100)
);

INSERT INTO students (full_name, group_name, score)
VALUES
    ('Ivan Petrenko', 'CS-21', 88),
    ('Olena Koval', 'CS-21', 94),
    ('Andrii Melnyk', 'CS-21', 79);

SELECT id, full_name, group_name, score
FROM students
ORDER BY id;
