with cte as (
select p.product_id, p.user_id, p.quantity, pi.category
from ProductPurchases p join ProductInfo pi
on p.product_id=pi.product_id
)
select p1.product_id as product1_id, p2.product_id as product2_id,
p1.category as product1_category, p2.category as product2_category,
count(p1.user_id)as customer_count 
from cte p1 join cte p2 
ON p1.user_id = p2.user_id          
and p1.product_id < p2.product_id 
group by p1.product_id, p2.product_id, p1.category, p2.category
having count(p1.user_id)>=3
order by customer_count desc, product1_id asc ,product2_id asc;