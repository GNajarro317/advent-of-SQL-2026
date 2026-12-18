-- Advent of SQL 2026
-- Day 6 - Changed Overnight
-- Count children who were nice at the end of November 16 but are naughty now.

with early_score_list as (
  select
    child_id
  from nice_list_log
  where logged_at < '2026-11-17'
  group by child_id
  having sum(points) >= 0
),

late_log_list as (
  select
    child_id
  from nice_list_log
  group by child_id
  having min(logged_at) > '2026-11-16'
),

nov_list as (
  select child_id from early_score_list
  union all
  select child_id from late_log_list
),

dec_list as (
  select
    child_id
  from nice_list_log
  group by child_id
  having sum(points) < 0
)

select
  count(dec_list.child_id) as children
from nov_list
  inner join dec_list
    on nov_list.child_id = dec_list.child_id
;
