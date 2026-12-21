-- Advent of SQL 2026
-- Day 18 - Caught in the Act
-- For each fake entry, find who was inside the Logistics Bay at that moment, based on their latest door swipe.

with entries as (
  select
    id,
    logged_at
  from nice_list_log
  where terminal = 'LOGI-07'
    and time(logged_at) < '05:00'
),

latest as (
  select
    e.id as entry_id,
    s.elf_id,
    s.door,
    s.direction,
    row_number() over (partition by e.id, s.elf_id order by s.swiped_at desc) as number
  from entries e
    join door_swipes s
      on s.swiped_at <= e.logged_at
)

select
  el.name as elf,
  count(*) as entries
from latest l
  join elves el
    on el.id = l.elf_id
where l.number = 1
  and l.door = 'Logistics Bay'
  and l.direction = 'in'
group by el.name
order by entries desc, elf
;
