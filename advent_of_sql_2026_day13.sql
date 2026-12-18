-- Advent of SQL 2026
-- Day 13 - Chain of Command
-- List everyone above Holly Frostwhistle in the chain of command, with their level.

with recursive manager as (
  select
    id,
    name,
    manager_id,
    0 as level
  from elves
  where id = 9

  union all

  select
    e.id,
    e.name,
    e.manager_id,
    cast(m.level as integer) + 1 as level
  from elves e
    inner join manager m
      on e.id = m.manager_id
)

select
  name,
  cast(level as integer) as level
from manager
where level > 0
;
