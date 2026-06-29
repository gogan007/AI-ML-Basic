CREATE TABLE users(
	id SERIAL PRIMARY KEY,
	name VARCHAR(100),
	gmail VARCHAR(150),
	is_active BOOLEAN

);

SELECT * 
FROM pg_tables
WHERE schemaname = 'public';

DROP TABLE users;