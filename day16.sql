-- Advent of SQL 2026
-- Day 16 - Night Swipes
-- Which elves swiped in to the Logistics Bay between 00:00 and 04:59 in November, and on how many nights.

select
  name as elf,
  count(distinct date(swiped_at)) as nights
from door_swipes ds
  left join elves e
    on ds.elf_id = e.id
where time(swiped_at) between '00:00:00' and '04:59:00' and direction = 'in'
group by name
order by nights desc, name
;
