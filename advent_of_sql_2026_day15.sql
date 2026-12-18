-- Advent of SQL 2026
-- Day 15 - Cookie Fuel
-- Total cookies per day with a 3-day moving average, for November 24 to 30.

with daily_totals as (
  select
    date(baked_at) as day,
    sum(cookies) as cookies
  from cookie_batches
  group by date(baked_at)
),

rolling_avg as (
  select
    day,
    cookies,
    avg(cookies) over (
      order by day
      rows between 2 preceding and current row
    ) as avg_3d
  from daily_totals
)

select
  avg_3d,
  cookies,
  day
from rolling_avg
where day between '2026-11-24' and '2026-11-30'
order by day
;
