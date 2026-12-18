-- Advent of SQL 2026
-- Day 1 - Report for Duty
-- List everyone in the Wrapping department, in alphabetical order.

select
  name
from elves
where department = 'Wrapping'
order by name
;
