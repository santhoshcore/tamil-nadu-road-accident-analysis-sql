# Tamil Nadu Road Accident Analysis (SQL)

A small SQL project where I looked at road accidents and deaths across Tamil Nadu districts using MySQL. I wanted to find out where the most deaths happen, where an accident is most likely to be fatal, how things changed from 2021 to 2023, and how much of it is hit and run.

## Questions I tried to answer
1. Which districts had the most road deaths in 2023?
2. Which districts have the deadliest accidents (deaths per 100 accidents)?
3. How did accidents change from 2021 to 2023?
4. What are the state totals for each year?
5. How many deaths were hit and run?
6. Which districts have the highest share of hit and run deaths?

## Data
| File | What it has | Years |
|---|---|---|
| `data/tn_accidents.csv` | accidents and deaths by district | 2021, 2022, 2023 |
| `data/tn_causes.csv` | road accident deaths by cause, by district | 2021 |

Source: OpenCity.in (Tamil Nadu government / police data).

## Tools
MySQL 8 and MySQL Workbench

## Data cleaning
The raw files needed some work before I could use them:
- removed the TOTAL rows so sums were not counted twice
- replaced `NA` and `-` with blanks (NULL)
- the first column name had a hidden character from Excel (`ï»¿sl_no`), so I renamed it
- the import wizard silently skipped 5 rows that had blank cells (Myiladuthurai in the accidents file, and Railway Chennai, Railway Trichy, Cyber Cell and Other Units in the causes file). I noticed because my row counts and totals did not match the source (37 rows instead of 38, 18201 deaths instead of 18347), and I inserted the missing rows manually
- fixed a double space in "Coimbatore City"

After the fixes the totals match the source: 38 and 47 rows, 18,347 deaths in 2023 and 15,384 deaths in 2021.

## Findings
- **Most deaths in 2023:** Coimbatore (1,044), then Chengalpattu (936) and Madurai (890). Chennai City is not in the top 10, with 504 deaths.
- **Deadliest accidents:** Tiruvannamalai had about 36 deaths per 100 accidents, followed by Perambalur (35.5) and The Nilgiris (35.2). Madurai and Dindigul show up in both the "most deaths" and "deadliest" lists.
- **State trend:** accidents went from 55,682 in 2021 to 67,213 in 2023 (about +21%), and deaths went from 15,384 to 18,347 (about +19%).
- **Biggest jumps:** Chengalpattu (+111%) and Thiruvallur (+106%) roughly doubled, but both jumped in 2022 while Chennai City dropped, so this may be a change in how or where accidents were recorded. I could not confirm the reason from this data.
- **Hit and run:** 1,150 of 15,384 deaths in 2021 (7.5%).
- **Hit and run by place:** city police units have the highest shares, led by Salem City at 28.2%, then Kanchipuram (18.8%) and Madurai City (15.6%).

## SQL used
select, where, group by, order by, sum / count / round, subqueries, calculated columns, null handling, insert / update / delete, rank() window function

## Limitations
- the causes data is only for 2021
- the causes file only separates hit and run from "other", so it does not show causes like speeding or drunk driving
- the files are district totals, not one row per accident, so I could not do time of day analysis
- district names and city units are not the same in both files, so I analysed the tables separately

## Files
- `sql/road_accident_project.sql` all the queries
- `data/` the cleaned csv files
- `screenshots/` results of each query
