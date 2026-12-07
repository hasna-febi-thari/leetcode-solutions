select person_name
from (select person_name,turn, sum(weight) over (order by turn) as weigh 
from queue) as temp
where weigh <= 1000
order by turn desc limit 1;