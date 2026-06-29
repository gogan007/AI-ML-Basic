select * from customers c
left join orders o
on c.cust_id = o.cust_id;

select * from orders o
left join customers c
on c.cust_id = o.cust_id;


select * from customers c
right join orders o
on c.cust_id = o.cust_id;

select * from orders o
right join customers c
on c.cust_id = o.cust_id;