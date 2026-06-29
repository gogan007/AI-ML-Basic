create view billing_info as
select 
	b.bill_id,
	c.cust_name,
	o.ord_date,
	p.p_name,
	b.quantity,
	p.price,
	(p.price * b.quantity) as total_price
from billing b
	join products p on b.p_id = p.p_id
	join orders o on b.ord_id = o.ord_id
	join customers c on o.cust_id = c.cust_id;

select * from billing_info;