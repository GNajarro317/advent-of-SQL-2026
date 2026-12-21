-- Advent of SQL 2026
-- Day 19 - A Heavy Sleigh
-- Compute the sleigh load in kg for the recorded list and the true list (ignoring fake entries).

with nice_list as (
  select
    child_id
  from nice_list_log nll
  group by nll.child_id
  having sum(points) >= 0
),

true_list as (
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

recorded_v as (
  select
    'recorded' as version,
    sum(gl.weight_g) / 1000.0 as load_kg
  from nice_list nl
    inner join gift_list gl
      on nl.child_id = gl.child_id
),

true_v as (
  select
    'true' as version,
    sum(gl.weight_g) / 1000.0 as load_kg
  from true_list tl
    inner join gift_list gl
      on tl.child_id = gl.child_id
)

select * from recorded_v
union all
select * from true_v
;
