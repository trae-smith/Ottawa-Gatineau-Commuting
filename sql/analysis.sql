-- 1. Where do each city's workers work, as a share of all their workers?
WITH shares AS (
  SELECT lives_in, works_in, total,
         ROUND(100.0 * total / SUM(total) OVER (PARTITION BY lives_in), 1) AS pct_of_residents
  FROM commuting
)
SELECT *
FROM shares
WHERE lives_in IN ('Ottawa', 'Gatineau')
  AND works_in IN ('Ottawa', 'Gatineau')
ORDER BY lives_in, works_in;

-- 2. Same city, across the river, in from elsewhere, or out to elsewhere
SELECT
  CASE
    WHEN lives_in = works_in THEN 'Same city'
    WHEN lives_in IN ('Ottawa', 'Gatineau')
     AND works_in IN ('Ottawa', 'Gatineau') THEN 'Across the river'
    WHEN works_in IN ('Ottawa', 'Gatineau') THEN 'In from elsewhere'
    ELSE 'Out to elsewhere'
  END AS flow_type,
  SUM(total) AS people
FROM commuting
GROUP BY flow_type
ORDER BY people DESC;

-- 3. Top 10 places sending workers into Ottawa or Gatineau
SELECT lives_in, works_in, total
FROM commuting
WHERE total > 0
  AND lives_in NOT IN ('Ottawa', 'Gatineau')
  AND works_in IN ('Ottawa', 'Gatineau')
ORDER BY total DESC
LIMIT 10;
