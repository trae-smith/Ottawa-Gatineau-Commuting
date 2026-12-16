# Ottawa–Gatineau commuting flows (2021 Census)

How many people cross the Ottawa River to get to work, and which communities send the most workers into Ottawa and Gatineau? I used SQL (DuckDB) to pull the answers out of a 2 GB Statistics Canada table and R to chart them.

Top 10 places sending workers into Ottawa or Gatineau

Key findings
The river commute is lopsided. 26.3% of Gatineau residents with a usual place of work have a job in Ottawa, but only 2.1% of Ottawa residents work in Gatineau. That is 20,945 people crossing from Gatineau to Ottawa and 4,840 going the other way.
Most people work in the city they live in. 274,610 of the roughly 355,600 people in these flows live and work in the same city (Ottawa or Gatineau).
More people commute in than out. 43,720 people live elsewhere and work in Ottawa or Gatineau, nearly four times the 11,480 who live in Ottawa or Gatineau and work elsewhere.
In the top 10, each side of the river feeds its own city. Seven of the top 10 feeder communities are in Ontario and send workers to Ottawa. The other three (Val-des-Monts, Cantley and L'Ange-Gardien) are in Quebec and send workers to Gatineau.
The biggest feeders are Clarence-Rockland (3,820 workers to Ottawa), Russell (3,180 to Ottawa) and Val-des-Monts (2,175 to Gatineau).
Data

Statistics Canada, Table 98-10-0459-01, Commuting flow from geography of residence to geography of work by gender: Census subdivisions, 2021 Census (25% sample). It counts employed people aged 15 and over with a usual place of work, by the municipality they live in and the municipality they work in.

The full table is about 2 GB, so it is not stored in this repository. From the table page, use the download options to get the entire table as a CSV, then unzip 98100459.csv.

How to reproduce
Download the data (above) and save 98100459.csv somewhere on your computer.
Install DuckDB or DBeaver with a DuckDB connection, and create a new database file.
Open sql/01_load_and_filter.sql, change the file path, and run it. This reads the 2 GB file and keeps only the rows involving Ottawa or Gatineau.
Run sql/02_clean.sql, then the queries in sql/03_analysis.sql.
Export the results of the first and last queries to data/commuters.csv and data/top_feeders.csv.
Knit r/commuting.Rmd (R with the tidyverse package) to redraw the chart.
What is in this repository
sql/      three scripts, run in order
data/     commuters.csv (the 517 home-to-work pairs with commuters) and top_feeders.csv (top 10)
r/        commuting.Rmd and its knitted PDF
charts/   top_feeders.png
Caveats
2021 was not a normal year. The Census took place in May 2021, during the pandemic, when many people were working from home.
Only people with a usual place of work are counted. People who work from home or have no fixed workplace are not in this table.
These are usual workplaces, not daily trips. That is why far-away places such as Toronto appear in the data.
Counts are randomly rounded to multiples of 5 to protect confidentiality, so totals can be slightly off. A 0 means none or only a few people (the smallest non-zero count in these results is 10).
Place names are not unique. I shortened the names, and about 200 of them are shared by more than one municipality (there are two Champlains, one in Ontario and one in Quebec). Matching on Statistics Canada's geographic codes would avoid this.
Men+ and Women+ include some non-binary people, so every result here uses the total column.
Ottawa and Gatineau mean the two cities themselves, not neighbouring municipalities.
Ideas for next steps
Join in Statistics Canada's commuting-time and mode-of-transport tables to see how long the trip takes and how people travel.
Match places by geographic code instead of name.
Repeat the analysis for another city.
Attribution

Adapted from Statistics Canada, Commuting flow from geography of residence to geography of work by gender: Census subdivisions, Table 98-10-0459-01, 2021 Census. This does not constitute an endorsement by Statistics Canada of this product.

This is a personal project that uses only public data.
