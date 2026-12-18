-- Advent of SQL 2026
-- Day 5 - Checking It Twice
-- Count the children on the nice and naughty sides of the list.

with total_score as (
  select
    child_id,
    sum(points) as total_points
  from nice_list_log
  group by child_id
)

select
  case when total_points >= 0 then 'nice' else 'naughty' end as status,
  count(child_id) as children
from total_score
group by status
order by status
;
