CREATE TABLE students (
    s_id SERIAL PRIMARY KEY,
    s_name VARCHAR(50) NOT NULL
);

CREATE TABLE courses (
    c_id SERIAL PRIMARY KEY,
    c_name VARCHAR(50) NOT NULL,
    fee NUMERIC NOT NULL
);

INSERT INTO Students (s_name) VALUES
('Raju'),
('Sham'),
('Alex');

INSERT INTO courses (c_name, fee)
VALUES
('Math', 500.00),
('Phy', 600.00),
('Che', 700.00);

CREATE TABLE enrollment (
    enroll_id SERIAL PRIMARY KEY,
    s_id INT NOT NULL,
    c_id INT NOT NULL,
    enroll_date DATE NOT NULL,
    FOREIGN KEY (s_id) REFERENCES students(s_id),
    FOREIGN KEY (c_id) REFERENCES courses(c_id)
);

INSERT INTO enrollment (s_id, c_id, enroll_date)
VALUES
(1, 1, '2024-01-01'), -- Raju enrolled in Mathematics
(1, 2, '2024-01-15'), -- Raju enrolled in Physics
(2, 1, '2024-02-01'), -- Sham enrolled in Mathematics
(2, 3, '2024-02-15'), -- Sham enrolled in Chemistry
(3, 3, '2024-03-25'); -- Alex enrolled in Chemistry