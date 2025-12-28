-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: hard
--
-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

WITH daily_counts as(
select 
  sender_id,
date(sent_at) as message_date,
COUNT(*)as message_count
FROM npn_messages
GROUP by sender_id,DATE(sent_at)
),
ranked_users as (
  SELECT 
  *,
  rank() over(
  partition by message_date
  ORDER by message_count desc
  )as rnk
  FROM daily_counts
)
SELECT
  message_date,
u.user_name,
message_count
from ranked_users r
join npn_users u 
on r.sender_id=u.user_id
where r.rnk=1
order by message_date;
