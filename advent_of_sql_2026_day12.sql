-- Advent of SQL 2026
-- Day 12 - Quality Control
-- Among elves with at least 20 builds, find the 3 with the highest failure rate.

with fails as (
  select
    elf_id,
    case when passed_qc = 0 then 1 else 0 end as fails
  from builds
),

total_fails as (
  select
    elf_id,
    sum(fails) as all_fails
  from fails
  group by elf_id
),

total_builds as (
  select
    elf_id,
    count(toy_id) as builds
  from builds
  group by elf_id
)

select
  builds,
  name as elf,
  all_fails as failed
from (
  select
    name,
    tb.elf_id,
    cast(builds as real) as builds,
    cast(all_fails as real) as all_fails
  from total_builds tb
    left join total_fails tf
      on tb.elf_id = tf.elf_id
    left join elves e
      on tb.elf_id = e.id
)
order by all_fails / builds desc, name
limit 3
;
