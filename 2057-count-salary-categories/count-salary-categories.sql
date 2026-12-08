with cte as(
    select 
       (case when income< 20000 then 'Low Salary'
       when income > 50000 then 'High Salary'
       else 'Average Salary' end) as category
       from accounts
 union all
 values('Low Salary') , ('High Salary') , ('Average Salary')
)
select category,count(*)-1 as accounts_count
from cte
group by category;
