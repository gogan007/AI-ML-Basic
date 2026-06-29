CREATE TABLE courses(
	id SERIAL PRIMARY KEY,
	title VARCHAR(100),
	fee NUMERIC(10,2)

);

SELECT * 
FROM pg_tables
WHERE schemaname = 'public';

DROP TABLE users;