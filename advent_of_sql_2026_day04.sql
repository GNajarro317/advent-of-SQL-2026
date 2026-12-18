-- Advent of SQL 2026
-- Day 4 - Workshop Hours
-- Total build time of every wished-for toy per category, in hours.

with bt as (
  select
    toy_id,
    category,
    build_minutes
  from wishes
    left join toys
      on wishes.toy_id = toys.id
)

select
  category,
  sum(build_minutes) / 60.0 as hours
from bt
group by category
order by hours desc, category
;
