-- Advent of SQL 2026
-- Day 10 - Reindeer Games
-- Total the kilometres each reindeer flew in November 2026.

select
  r.name as reindeer,
  sum(f.km) as km
from flights f
  left join reindeer r
    on f.reindeer_id = r.id
where strftime('%m', flown_on) = '11'
group by r.name
order by km desc, reindeer
;
