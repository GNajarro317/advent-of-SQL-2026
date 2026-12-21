# Advent of SQL 2026 - Problems
 
## The Data
The North Pole's tables, a snapshot taken on December 1, 2026. All times are North Pole time (UTC).
 
| Table | Columns |
|---|---|
| elves | id, name, department, hired_on TEXT ('YYYY-MM-DD'), manager_id (→ elves.id, NULL for the Head Elf) |
| elf_leave | elf_id, from_date TEXT ('YYYY-MM-DD'), to_date TEXT ('YYYY-MM-DD') (both days included) |
| children | id, name, country, city, utc_offset REAL, age |
| wishes | child_id, toy_id, rank (1 = top wish) |
| toys | id, name, category, build_minutes, weight_g |
| nice_list_log | id, child_id, logged_at TEXT ('YYYY-MM-DD HH:MM:SS'), points, reason, recorded_by (→ elves.id), terminal (→ terminals.id) |
| terminals | id, location, department |
| reindeer | id, name, max_load_kg |
| flights | id, reindeer_id, flown_on TEXT ('YYYY-MM-DD'), km, carrots |
| builds | id, toy_id, elf_id, built_at TEXT ('YYYY-MM-DD HH:MM:SS'), minutes, passed_qc INTEGER (1 / 0) |
| cookie_batches | id, baked_at TEXT ('YYYY-MM-DD HH:MM:SS'), elf_id, cookies |
| door_swipes | id, elf_id, swiped_at TEXT ('YYYY-MM-DD HH:MM:SS'), door, direction ('in' or 'out') |
 
---
 
## Day 1 - Report for Duty
**Difficulty:** Easy | **Tags:** WHERE, ORDER BY
 
**Scenario:** On your first day as the North Pole's data elf, the Wrapping team wants to see who's on their rota.
 
**Task:** List the names of everyone in the Wrapping department, in alphabetical order. Return just `name`.
 
**Expected output:** 8 rows, columns `name`. Order matters.
 
---
 
## Day 2 - Letters from Everywhere
**Difficulty:** Easy | **Tags:** GROUP BY, COUNT
 
**Scenario:** The sleigh team wants to know where all the children who wrote to Santa live before planning the route.
 
**Task:** Count the children per country. Return `country` and `children`, the most children first, then by country name.
 
**Expected output:** 15 rows, columns `country, children`. Order matters.
 
---
 
## Day 3 - Most Wanted
**Difficulty:** Easy | **Tags:** JOIN, GROUP BY, LIMIT
 
**Scenario:** The Toy Workshop needs to know which toys to start on first. Each row of `wishes` is one toy on one child's list.
 
**Task:** Find the 3 most wished-for toys. Return `toy` (the toy's name) and `wishes` (how many wish lists include it), most wishes first. Break ties by toy name.
 
**Expected output:** 3 rows, columns `toy, wishes`. Order matters.
 
---
 
## Day 4 - Workshop Hours
**Difficulty:** Easy | **Tags:** JOIN, SUM, integer division
 
**Scenario:** The workshop wants to know how long building every wished-for toy will take.
 
**Task:** For each toy category, add up the build time of every wished-for toy and return it in hours (minutes ÷ 60). Most hours first, then by category.
 
**Expected output:** 7 rows, columns `category, hours`. Order matters.
 
---
 
## Day 5 - Checking It Twice
**Difficulty:** Easy | **Tags:** CTE, CASE, GROUP BY
 
**Scenario:** The Nice List is a log of deeds with positive or negative points. A child's score is the sum of their points, and a child is nice when their score is 0 or more.
 
**Task:** Count the children on each side of the list. Return `status` ('nice' or 'naughty') and `children`, sorted by status.
 
**Expected output:** 2 rows, columns `status, children`. Order matters.
 
---
 
## Day 6 - Changed Overnight
**Difficulty:** Medium | **Tags:** FILTER, conditional sums, HAVING
 
**Scenario:** The Nice List looked normal at its last full check on November 16, so anything wrong happened after that.
 
**Task:** How many children were nice at the end of November 16 (their score from entries before 2026-11-17 was 0 or more; no entries counts as 0) but are naughty now? Return one row with one column, `children`.
 
**Expected output:** 1 row, columns `children`.
 
---
 
## Day 7 - The Night Shift
**Difficulty:** Medium | **Tags:** date(), time()
 
**Scenario:** The Nice List Office is open 8:00 to 19:00, so nobody should be writing to the list overnight.
 
**Task:** Find the entries made between 00:00 and 04:59, and count them per night. Return `night` (the date, as a DATE) and `entries`, in date order.
 
**Expected output:** 6 rows, columns `night, entries`. Order matters.
 
---
 
## Day 8 - Whose Badge?
**Difficulty:** Medium | **Tags:** JOIN, GROUP BY
 
**Scenario:** Every entry records `recorded_by`, the elf whose badge was used to log in.
 
**Task:** For the night entries (00:00 to 04:59), count the entries per elf. Return `elf` (the elf's name) and `entries`, most entries first, then by name.
 
**Expected output:** 4 rows, columns `elf, entries`. Order matters.
 
---
 
## Day 9 - Wish You Were Here
**Difficulty:** Medium | **Tags:** range join, BETWEEN
 
**Scenario:** The elves whose badges were used were supposedly on leave. Time off is recorded in `elf_leave`, with both `from_date` and `to_date` included.
 
**Task:** Count the Nice List entries (at any time of day) that were recorded under the badge of an elf who was on leave that day. Return `elf` and `entries`, most entries first, then by name.
 
**Expected output:** 3 rows, columns `elf, entries`. Order matters.
 
---
 
## Day 10 - Reindeer Games
**Difficulty:** Easy | **Tags:** JOIN, date range
 
**Scenario:** Reindeer Care keeps a training log of every practice flight in `flights`.
 
**Task:** Total the kilometres each reindeer flew in November 2026. Return `reindeer` (the name) and `km`, most first, then by name.
 
**Expected output:** 8 rows, columns `reindeer, km`. Order matters.
 
---
 
## Day 11 - Grounded
**Difficulty:** Easy | **Tags:** MAX, HAVING
 
**Scenario:** One reindeer was hurt in practice and has been quietly kept out of the air.
 
**Task:** Find every reindeer whose last flight was before 2026-11-26. Return `reindeer` and `last_flight` (the date of that flight), sorted by name.
 
**Expected output:** 1 row, columns `reindeer, last_flight`. Order matters.
 
---
 
## Day 12 - Quality Control
**Difficulty:** Medium | **Tags:** FILTER, HAVING, ratio ordering
 
**Scenario:** Every finished toy is in `builds`, and `passed_qc` says whether it passed quality control.
 
**Task:** Among elves with at least 20 builds, find the 3 with the highest failure rate (failed builds ÷ builds). Return `elf`, `builds` and `failed`, highest rate first, ties by name.
 
---
 
## Day 13 - Chain of Command
**Difficulty:** Medium | **Tags:** WITH RECURSIVE
 
**Scenario:** Leave requests go up the chain of management, so whoever knew Holly would be away might be above her. Each elf has a `manager_id` pointing at their manager.
 
**Task:** List everyone above Holly Frostwhistle in the chain of command. Return `name` and `level` (1 = her direct manager, 2 = their manager, and so on), in level order.
 
**Expected output:** 3 rows, columns `name, level`. Order matters.
 
---
 
## Day 14 - Which Terminal?
**Difficulty:** Medium | **Tags:** JOIN, multi-column GROUP BY
 
**Scenario:** Badges can be borrowed, but terminals can't move. Each entry records the terminal it was typed on.
 
**Task:** For the night entries (00:00 to 04:59), count entries per terminal. Return `terminal`, `location` and `entries`, most entries first, then by terminal.
 
**Expected output:** 2 rows, columns `terminal, location, entries`. Order matters.
 
---
 
## Day 15 - Cookie Fuel
**Difficulty:** Medium | **Tags:** window functions, ROWS BETWEEN
 
**Scenario:** The Kitchen bakes every day and wants to know whether the investigators are eating more cookies than usual.
 
**Task:** Total the cookies per day, and add a 3-day moving average (that day and the two before it). Return `day` (a DATE), `cookies` and `avg_3d` for November 24 to 30, in date order.
 
**Expected output:** 7 rows, columns `day, cookies, avg_3d`. Order matters.
 
---
 
## Day 16 - Night Swipes
 
**Scenario:** The Kitchen noticed the Logistics night crew taking cookies on nights they don't normally work, so the next stop is the door swipe log.
 
**Task:** Which elves swiped in to the Logistics Bay between 00:00 and 04:59 in November, and on how many different nights? Return `elf` and `nights`, most nights first, then by name.
 
**Expected output:** 3 rows, columns `elf, nights`. Order matters.
 
---
 
## Day 17 - Every Single Time
**Difficulty:** Hard | **Tags:** relational division, HAVING count = subquery
 
**Scenario:** A suspect has to have been in the Logistics Bay on every night the list was tampered with, not just most of them.
 
**Task:** The edit nights are the dates with a night entry (00:00 to 04:59) on terminal LOGI-07. Return the elves who swiped in to the Logistics Bay between 00:00 and 04:59 on every edit night: just `elf`, sorted by name.
 
**Expected output:** 2 rows, columns `elf`. Order matters.
 
---
 
## Day 18 - Caught in the Act
**Difficulty:** Hard | **Tags:** latest row before a time, ROW_NUMBER
 
**Scenario:** Being in the building isn't enough. The question now is who was inside the Logistics Bay at the exact moment each fake entry was typed.
 
**Task:** An elf was inside at the moment of an entry when their latest door swipe at or before that moment was an 'in' at the 'Logistics Bay'. For each fake entry (night entries on LOGI-07), find who was inside. Return `elf` and `entries` (how many fake entries they were inside for), most first, then by name.
 
**Expected output:** 1 row, columns `elf, entries`. Order matters.
 
---
 
## Day 19 - A Heavy Sleigh
**Difficulty:** Hard | **Tags:** FILTER, UNION ALL
 
**Scenario:** Every nice child gets every toy on their wish list, so the Nice List decides how heavy the sleigh is. Toys have a `weight_g` in grams.
 
**Task:** Compute the sleigh load in kg for two versions of the list: 'recorded' (every entry counts) and 'true' (ignoring the fake entries: night entries on LOGI-07). Return `version` and `load_kg`, sorted by version.
 
**Expected output:** 2 rows, columns `version, load_kg`. Order matters.
 
---
 
## Day 20 - Seven Reindeer
**Difficulty:** Medium | **Tags:** IN (subquery), SUM
 
**Scenario:** Each reindeer can pull `max_load_kg`, but only reindeer that are still flying can pull anything on Christmas Eve.
 
**Task:** Add up the `max_load_kg` of every reindeer that has flown on or after 2026-11-26. Return one row: `capacity_kg`.
 
**Expected output:** 1 row, columns `capacity_kg`.
 
---
 
## Day 21 - Racing the Sun
**Difficulty:** Medium | **Tags:** CTE, COUNT(DISTINCT), ORDER BY
 
**Scenario:** Santa delivers at midnight local time, so the route starts with the biggest `utc_offset` and works west. The plan uses the true list.
 
**Task:** For the children who are nice on the true list (ignoring the fake entries), group by `utc_offset`. Return `utc_offset`, `children` and `load_kg` (the weight of all their wished toys), from the biggest offset to the smallest.
 
**Expected output:** 13 rows, columns `utc_offset, children, load_kg`. Order matters.