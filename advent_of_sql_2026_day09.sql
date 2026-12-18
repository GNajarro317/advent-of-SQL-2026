-- Advent of SQL 2026
-- Day 9 - Wish You Were Here
-- Count Nice List entries recorded under the badge of an elf who was on leave that day.

select
  e.name as elf,
  count(nll.id) as entries
from elf_leave el
  left join nice_list_log nll
    on el.elf_id = nll.recorded_by
  left join elves e
    on el.elf_id = e.id
where logged_at between from_date and to_date
group by elf
order by entries desc, elf
;
