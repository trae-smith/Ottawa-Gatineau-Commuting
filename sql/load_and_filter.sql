SELECT *
FROM read_csv('C:\Users\tdthe\Downloads\98100459-eng\98100459.csv', all_varchar = true)
LIMIT 10;

CREATE OR REPLACE TABLE ott_gat AS
SELECT *
FROM read_csv('C:\Users\tdthe\Downloads\98100459-eng\98100459.csv', all_varchar = true)
WHERE DGUID IN ('2021A00053506008', '2021A00052481017')
   OR "Place of work" IN ('Ottawa (CV), Ont.', 'Gatineau (V), Que.');

SELECT *
FROM ott_gat
WHERE DGUID IN ('2021A00053506008', '2021A00052481017')
  AND "Place of work" IN ('Ottawa (CV), Ont.', 'Gatineau (V), Que.');

