CREATE TABLE employee(
	id SERIAL PRIMARY KEY,
	first_name varchar(100) NOT NULL,
	last_name varchar(100) NOT NULL,
	email VARCHAR(150) NOT NULL UNIQUE,
	dept VARCHAR(50),
	salary INT NOT NULL DEFAULT(30000),
-- salary DECIMAL(10,2) NOT NULL DEFAULT 30000.00,
	hire_date DATE NOT NULL
);