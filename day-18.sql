-- SQL Advent Calendar - Day 18
-- Title: 12 Days of Data - Progress Tracking
-- Difficulty: hard
--
-- Question:
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--

-- Table Schema:
-- Table: daily_quiz_scores
--   subject: VARCHAR
--   quiz_date: DATE
--   score: INTEGER
--

-- My Solution:

SELECT
  subject,
  (
    SELECT score
  from daily_quiz_scores d2
  WHERE d2.subject = d1.subject
  ORDER BY quiz_date
  LIMIT 1
  )
  as first_score,
  (
  SELECT score
  FROM daily_quiz_scores d3
  WHERE d3.subject =d1.subject
  ORDER BY quiz_date DESC
  LIMIT 1
  )
as last_score
from daily_quiz_scores d1
GROUP BY subject;
