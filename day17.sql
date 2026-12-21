-- Advent of SQL 2026
-- Day 17 - Every Single Time
-- Return the elves who swiped in to the Logistics Bay between 00:00 and 04:59 on every edit night.

select
  name as elf
from door_swipes ds
  left join elves e
    on ds.elf_id = e.id
where time(swiped_at) < '05:00:00'
  and date(swiped_at) in (
    select
      distinct date(logged_at) as nights
    from nice_list_log nll
    where terminal = 'LOGI-07'
      and time(logged_at) < '05:00:00'
  )
  and door = 'Logistics Bay'
  and direction = 'in'
group by name
having count(distinct date(swiped_at)) = (
  select
    count(distinct date(logged_at))
  from nice_list_log
  where terminal = 'LOGI-07'
    and time(logged_at) < '05:00:00'
)
order by name
;
