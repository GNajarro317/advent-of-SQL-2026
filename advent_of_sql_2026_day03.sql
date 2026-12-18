-- Advent of SQL 2026
-- Day 3 - Most Wanted
-- Find the 3 most wished-for toys, most wishes first, ties broken by toy name.

select
  name as toy,
  count(child_id) as wishes
from wishes
  left join toys
    on wishes.toy_id = toys.id
group by toy_id
order by count(child_id) desc, name
limit 3
;
