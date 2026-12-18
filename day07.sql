-- Advent of SQL 2026
-- Day 7 - The Night Shift
-- Count Nice List entries made between 00:00 and 04:59, per night.

select
  date(logged_at) as night,
  count(id) as entries
from nice_list_log
where time(logged_at) between '00:00:00' and '04:59:00'
group by date(logged_at)
order by night
;
