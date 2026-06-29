--> 1
select p_name, sum(total_price)
	from billing_info
	group by p_name;

--> 2
select cust_name, count(quantity) as items, sum(total_price)
	from billing_info
	group by cust_name;

--> 3
select p_name, sum(total_price)
	from billing_info
	group by p_name
	having sum(total_price) > 1500;


--> 4
select p_name, sum(total_price)
	from billing_info
	group by rollup (p_name);

--> 5
select p_name, sum(total_price)
	from billing_info
	group by rollup (p_name)
	order by sum(total_price);

--> 6
select coalesce (p_name, 'Total'),
	sum(total_price)
from billing_info
	group by rollup (p_name)
	order by sum(total_price);