-- Advent of SQL 2026
-- Day 14 - Which Terminal?
-- Count night entries (00:00 to 04:59) per terminal, with its location.

select
  t.id as terminal,
  t.location,
  count(nll.id) as entries
from terminals t
  left join nice_list_log nll
    on t.id = nll.terminal
where time(logged_at) between '00:00:00' and '04:59:00'
group by t.id
order by entries desc, t.id
;
