-- Advent of SQL 2026
-- Day 11 - Grounded
-- Find every reindeer whose last flight was before 2026-11-26.

select
  name as reindeer,
  max(flown_on) as last_flight
from flights f
  left join reindeer r
    on f.reindeer_id = r.id
group by name
having max(flown_on) < '2026-11-26'
order by name
;
