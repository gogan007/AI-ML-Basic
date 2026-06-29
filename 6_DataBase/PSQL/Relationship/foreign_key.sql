CREATE TABLE customers (  
          cust_id SERIAL PRIMARY KEY, 
          cust_name VARCHAR(100) NOT NULL,
		  cust_gmail VARCHAR(100) NOT NULL 
);

CREATE TABLE orders ( 
            ord_id SERIAL PRIMARY KEY, 
            ord_date DATE NOT NULL, 
            price NUMERIC NOT NULL,
            cust_id INTEGER NOT NULL, 
            FOREIGN KEY (cust_id) REFERENCES 
            customers (cust_id) 
);


INSERT INTO customers (cust_name,cust_gmail)
VALUES 
('Raju', 'raju007@gmail.com'),
('Sham', 'sham018@gmail.com'),
('Paul', 'paul010@gmail.com'),
('Alex', 'alex045@gmail.com');


INSERT INTO orders (ord_date, cust_id, price)
VALUES 
('2024-01-01', 1, 250.00),  
('2024-01-15', 1, 300.00),  
('2024-02-01', 2, 150.00),
('2024-03-01', 3, 450.00),
('2024-04-04', 2, 550.00);