-- SQL Advent Calendar - Day 15
-- Title: The Grinch's Mischief Tracker
-- Difficulty: hard
--
-- Question:
-- The Grinch is tracking his daily mischief scores to see how his behavior changes over time. Can you find how many points his score increased or decreased each day compared to the previous day?
--
-- The Grinch is tracking his daily mischief scores to see how his behavior changes over time. Can you find how many points his score increased or decreased each day compared to the previous day?
--

-- Table Schema:
-- Table: grinch_mischief_log
--   log_date: DATE
--   mischief_score: INTEGER
--

-- My Solution:

SELECT
  log_date,
mischief_score,
mischief_score 
-( 
    SELECT mischief_score
  from grinch_mischief_log
  WHERE log_date < g.log_date
  ORDER BY log_date DESC
  LIMIT 1
)as daily_score_change
from grinch_mischief_log g
ORDER by log_date;
