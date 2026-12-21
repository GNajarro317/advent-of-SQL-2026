# Advent of SQL 2026
 
## Date created
Date project was created: 12-01-2026 | Date README file was last updated: 12-21-2026
 
## Project Title
Advent of SQL 2026
 
## Description
This project works through the Advent of SQL 2026 challenges, a daily set of SQL puzzles built around a North Pole mystery. Someone has been tampering with Santa's Nice List, and each day's query uncovers another clue from the workshop's tables. It's included as a focused SQL practice project to reinforce filtering, joins, aggregation, CTEs, recursive queries, date and time handling, and window functions.
 
The challenges run on Turso (SQLite), so the solutions use SQLite syntax and functions like `date()`, `time()`, and `strftime()`.
 
This repo includes solutions for Days 1 through 21, with each day saved in its own file.
 
The days included are:
 
* Day 1 - Report for Duty: filtering elves by department and sorting alphabetically
* Day 2 - Letters from Everywhere: counting children per country and sorting by count, then name
* Day 3 - Most Wanted: joining wishes to toys and returning the top 3 most wished-for toys
* Day 4 - Workshop Hours: totaling build minutes per toy category and converting to hours
* Day 5 - Checking It Twice: summing points per child in a CTE, then labeling and counting nice vs. naughty with CASE WHEN
* Day 6 - Changed Overnight: comparing scores before and after a cutoff date with HAVING across several CTEs to find children who flipped from nice to naughty
* Day 7 - The Night Shift: extracting the date and time from a timestamp to count overnight entries per night
* Day 8 - Whose Badge?: joining overnight entries to elves to see whose badges were used
* Day 9 - Wish You Were Here: a range join between leave periods and log entries to find entries made by elves who were on leave
* Day 10 - Reindeer Games: filtering flights to November and totaling kilometres per reindeer
* Day 11 - Grounded: finding each reindeer's last flight with MAX and filtering with HAVING
* Day 12 - Quality Control: calculating failed builds with CASE WHEN, joining build and fail totals, and ranking elves by failure rate
* Day 13 - Chain of Command: walking up the management chain with WITH RECURSIVE and tracking the level
* Day 14 - Which Terminal?: joining overnight entries to terminals to see where they were typed
* Day 15 - Cookie Fuel: daily cookie totals with a 3-day moving average using ROWS BETWEEN
* Day 16 - Night Swipes: counting distinct nights each elf swiped in to the Logistics Bay overnight
* Day 17 - Every Single Time: relational division, keeping only elves whose count of distinct nights matches the total number of edit nights from a subquery
* Day 18 - Caught in the Act: joining each fake entry to every earlier door swipe and using ROW_NUMBER to find each elf's latest swipe at that moment
* Day 19 - A Heavy Sleigh: building a recorded and a true version of the nice list, totaling wished toy weight for each, and stacking them with UNION ALL
* Day 20 - Seven Reindeer: filtering reindeer with an IN subquery to total the capacity of the ones still flying
* Day 21 - Racing the Sun: grouping nice children on the true list by UTC offset to count children and total toy weight for the delivery route
 
The challenge requirements and source data are provided by Advent of SQL. The SQL solutions in this repository are my own.
 
## Files
 
* `problem.md` - data tables, challenge scenarios, tags, and tasks for each day
* `advent_of_sql_2026_day01.sql` through `advent_of_sql_2026_day21.sql` - one solution file per day
 
## Key Takeaways
These problems reinforced:
 
* Filtering with WHERE and sorting on multiple columns with ORDER BY
* Aggregating with COUNT, SUM, AVG, and MAX
* Filtering aggregated results with HAVING
* Joins across lookup and transaction tables
* Range joins, matching a timestamp to a start and end date
* CTEs for breaking a problem into steps
* CASE WHEN for labeling and conditional counting
* UNION ALL for combining lists of IDs and stacking summary rows
* Recursive CTEs (WITH RECURSIVE) for walking a hierarchy
* Extracting dates and times from timestamps with `date()`, `time()`, and `strftime()`
* Counting distinct days with COUNT(DISTINCT ...)
* Casting to REAL to avoid integer division when calculating rates
* Window functions (AVG OVER with ROWS BETWEEN) for moving averages
* Window functions (ROW_NUMBER) for finding the latest row before a point in time
* Relational division with HAVING COUNT = subquery
* Filtering with IN subqueries
* Excluding a set of rows with NOT (...)
 
## Data Source
[Advent of SQL 2026](https://visualeaf.com/advent-of-sql/)
 