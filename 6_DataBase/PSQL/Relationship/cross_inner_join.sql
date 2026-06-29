select * from customers cross join orders;

select * from orders cross join customers;


select * from customers c
inner join orders o
on c.cust_id = o.cust_id;


select c.cust_name, count(o.ord_id) from customers c
inner join orders o
on c.cust_id = o.cust_id
group by c.cust_name;


select c.cust_name, sum(o.price) from customers c
inner join orders o
on c.cust_id = o.cust_id
group by c.cust_name;