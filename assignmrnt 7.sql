-- running sum 

select order_id, order_date, qty, sales,
sum(qty) over (order by order_date) as running_qty_sum,
sum(sales) over (order by order_date) as running_sales_sum
from sales;

--running average 

select order_id, order_date, qty, sales,
avg(qty) over (order by order_date) as running_qty_avg,
avg(sales) over (order by order_date) as running_sales_avg
from sales;