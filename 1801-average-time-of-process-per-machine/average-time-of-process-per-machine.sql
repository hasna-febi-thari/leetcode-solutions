select machine_id,
round(avg(timestamp::numeric) filter(where activity_type='end')-
avg(timestamp::numeric) filter(where activity_type='start'),3) as processing_time
from activity
group by machine_id;
