with cte as ((
    select u.name as name, count(mr.rating) as rating 
    from users u
    left join movierating mr on u.user_id=mr.user_id
    group by u.name 
    order by rating desc, u.name limit 1
)
union all
(select m.title as name,avg(mr.rating) as rating 
from movies m
left join movierating mr on m.movie_id=mr.movie_id
where mr.created_at between '2020-02-01' and '2020-02-29'
group by m.title 
order by rating desc , m.title limit 1))
select name as results 
from cte;