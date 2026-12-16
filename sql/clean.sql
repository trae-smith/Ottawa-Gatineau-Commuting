CREATE OR REPLACE TABLE commuting AS
SELECT
  GEO                                  AS lives_in,
  split_part("Place of work", ' (', 1) AS works_in,  -- keeps just the city name
  TRY_CAST("Gender (3):Total - Gender[1]" AS INTEGER) AS total,
  TRY_CAST("Gender (3):Men+[2]"           AS INTEGER) AS men_plus,
  TRY_CAST("Gender (3):Women+[3]"         AS INTEGER) AS women_plus
FROM ott_gat;

SELECT * FROM commuting;


SELECT *
FROM commuting
WHERE total > 0
ORDER BY total DESC;
