-- Advent of SQL 2026
-- Day 21 - Racing the Sun
-- For children nice on the true list, count children and total toy weight per utc_offset, biggest offset first.

with true_list as (
  select
    child_id
  from nice_list_log nll
  where not (terminal = 'LOGI-07'
    and time(logged_at) < '05:00:00')
  group by nll.child_id
  having sum(points) >= 0
),

gift_list as (
  select
    child_id,
    toy_id,
    t.weight_g
  from wishes w
    left join toys t
      on w.toy_id = t.id
),

combined_list as (
  select
    gl.child_id,
    c.utc_offset,
    gl.toy_id,
    gl.weight_g / 1000.0 as weight_kg
  from true_list tl
    inner join gift_list gl
      on tl.child_id = gl.child_id
    inner join children c
      on tl.child_id = c.id
)

select
  utc_offset,
  count(distinct child_id) as children,
  sum(weight_kg) as load_kg
from combined_list
group by utc_offset
order by utc_offset desc
;
