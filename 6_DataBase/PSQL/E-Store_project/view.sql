--> 1
select p.p_name
from billing b
	join products p on b.p_id = p.p_id;

--> 2
select 
	p.p_name,
	b.quantity
from billing b
	join products p on b.p_id = p.p_id;

--> 3
select 
	b.bill_id,
	p.p_name,
	b.quantity,
	p.price
from billing b
	join products p on b.p_id = p.p_id;

--> 4
select 
	b.bill_id,
	o.ord_date,
	p.p_name,
	b.quantity,
	p.price
from billing b
	join products p on b.p_id = p.p_id
	join orders o on b.ord_id = o.ord_id;

--> 5
select 
	b.bill_id,
	c.cust_name,
	o.ord_date,
	p.p_name,
	b.quantity,
	p.price 
from billing b
	join products p on b.p_id = p.p_id
	join orders o on b.ord_id = o.ord_id
	join customers c on o.cust_id = c.cust_id;


--> 6
select 
	b.bill_id,
	c.cust_name,
	o.ord_date,
	p.p_name,
	b.quantity,
	p.price,
	(p.price * b.quantity) as total_bill
from billing b
	join products p on b.p_id = p.p_id
	join orders o on b.ord_id = o.ord_id
	join customers c on o.cust_id = c.cust_id;


--> 7
SELECT 
	c.cust_name,
	o.ord_date,
	p.p_name,
	p.price,
	b.quantity,
	(b.quantity*p.price) AS total_price
FROM billing b
	JOIN
	products p ON b.p_id=p.p_id
	JOIN
	orders o ON o.ord_id=b.ord_id
	JOIN
	customers c ON o.cust_id=c.cust_id;