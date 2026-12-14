--show all data
select * from Crimestats
--show only murder cases 
select  period , value 
from Crimestats
where series_name = 'Murder Cases'
order by period desc
--How many rows are in the table
select count(*) as totalRows
from Crimestats;
--Which crime has the highest TOTAl cases overall
select  series_name, sum(value) as TotalCases
from Crimestats
group by series_name
order by TotalCases desc
--What is the average murder cases per year
select  period  ,avg(value) as MurderCases
from Crimestats
where  series_name = 'Murder Cases'
group by period
 order by MurderCases desc
--in which year murder was the highest and the lowest
--Highest
select top 1 period ,value as MurderCases
from Crimestats
where series_name = 'Murder Cases'
order by MurderCases desc;
--Lowest
select top 1 period ,value as MurderCases
from Crimestats
where series_name = 'Murder Cases'
order by MurderCases asc;
--how much did murder increase from 2017/28 to 2023/24(growth)
select top 1 (select value from Crimestats where series_name = 'Murder Cases' and period = '2023/24')-
(select value from Crimestats where series_name = 'Murder Cases' and period = '2017/18') as MurderIncrease
from CrimeStats
--Compare Murder vs Contact Crimes side by side per year
select period,sum(case when series_name = 'Murder Cases' then value else 0 end )as MurderCases,
              sum(case when series_name = 'Contact Crimes' then value else 0 end) as ContactCrimes
from Crimestats
group by period
