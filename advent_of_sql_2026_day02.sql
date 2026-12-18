-- Advent of SQL 2026
-- Day 2 - Letters from Everywhere
-- Count the children per country, most children first, then by country name.

select
  country,
  count(name) as children
from children
group by country
order by count(name) desc, country
;
