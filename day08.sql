-- Advent of SQL 2026
-- Day 8 - Whose Badge?
-- Count night entries (00:00 to 04:59) per elf whose badge was used.

select
  name as elf,
  count(n.id) as entries
from nice_list_log n
  left join elves e
    on n.recorded_by = e.id
where time(logged_at) between '00:00:00' and '04:59:00'
group by name
order by entries desc, elf
;
