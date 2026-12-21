-- Advent of SQL 2026
-- Day 20 - Seven Reindeer
-- Add up the max_load_kg of every reindeer that has flown on or after 2026-11-26.

select
  sum(max_load_kg) as capacity_kg
from reindeer
where id in (
  select
    reindeer_id
  from flights
  where date(flown_on) >= '2026-11-26'
  group by reindeer_id
)
;
