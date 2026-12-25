-- tamil nadu road accident analysis
-- tables: tn_accidents (2021-2023), tn_causes (2021 only)
-- data from opencity.in

use road_safety;

-- checking the import, should be 38, 47, 18347, 15384
select
  (select count(*) from tn_accidents) as accident_rows,
  (select count(*) from tn_causes) as cause_rows,
  (select sum(deaths_2023) from tn_accidents) as deaths_2023,
  (select sum(neg_victims) from tn_causes) as neg_victims;


-- q1 top 10 districts by deaths in 2023
select district, acc_2023, deaths_2023
from tn_accidents
order by deaths_2023 desc
limit 10;


-- q2 deaths per 100 accidents in 2023, to see which districts are deadliest
select district, acc_2023, deaths_2023,
       round(100.0 * deaths_2023 / acc_2023, 1) as deaths_per_100
from tn_accidents
order by deaths_per_100 desc
limit 10;


-- q3 how much accidents grew from 2021 to 2023
-- myiladuthurai left out because it has no 2021 data
select district, acc_2021, acc_2023,
       acc_2023 - acc_2021 as increase,
       round(100.0 * (acc_2023 - acc_2021) / acc_2021, 1) as pct_change
from tn_accidents
where acc_2021 is not null
order by pct_change desc
limit 10;


-- q4 state total for each year
select sum(acc_2021) as acc_2021,
       sum(acc_2022) as acc_2022,
       sum(acc_2023) as acc_2023,
       sum(deaths_2021) as deaths_2021,
       sum(deaths_2022) as deaths_2022,
       sum(deaths_2023) as deaths_2023
from tn_accidents;


-- q5 hit and run deaths out of total deaths (2021)
select sum(hr_victims) as hit_and_run,
       sum(neg_victims) as total_deaths,
       round(100.0 * sum(hr_victims) / sum(neg_victims), 1) as hit_and_run_pct
from tn_causes;


-- q6 districts with highest hit and run share
-- only districts with 100+ deaths, railway and cyber cell rows are too small
select district, hr_victims, neg_victims,
       round(100.0 * hr_victims / neg_victims, 1) as hit_and_run_pct
from tn_causes
where neg_victims >= 100
order by hit_and_run_pct desc
limit 10;


-- extra: district rank by deaths for each year
-- 2021 rank for myiladuthurai doesnt mean anything, no data
select district,
       deaths_2021, rank() over (order by deaths_2021 desc) as rank_2021,
       deaths_2022, rank() over (order by deaths_2022 desc) as rank_2022,
       deaths_2023, rank() over (order by deaths_2023 desc) as rank_2023
from tn_accidents
order by rank_2023
limit 10;