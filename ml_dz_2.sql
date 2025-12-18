-- 1
select
cs.time_of_day,
count(*) as countOrder,
round(sum(cs.money),1) as sumAmount
from `itstep-382618`.shopsales.sales_coffee cs
where cs.Date between '2024-01-01' and '2024-12-31'
group by cs.time_of_day;
select
cs.time_of_day,
count(cs.cash_type) as countOrder,
sum(cs.money) as sumAmount
from `itstep-382618`.shopsales.sales_coffee cs
where cs.Date >= '2024-01-01' and cs.Date <= '2024-12-31'
group by cs.time_of_day;

-- 2
select
cs.coffee_name,
count(*) as countOrder,
round(sum(cs.money),1) as sumAmount,
round(avg(cs.money),1) as avgCheck
from `itstep-382618`.shopsales.sales_coffee cs
where cs.Month_name in ('October','November','December')
group by cs.coffee_name;
select
cs.coffee_name,
count(cs.cash_type) as countOrder,
sum(cs.money) as sumAmount,
sum(cs.money) / count(cs.cash_type) as avgCheck
from `itstep-382618`.shopsales.sales_coffee cs
where cs.Month_name in ('October','November','December')
group by cs.coffee_name;
select
cs.coffee_name,
count(*) as countOrder,
sum(cs.money) as sumAmount,
avg(cs.money) as avgCheck
from `itstep-382618`.shopsales.sales_coffee cs
where cs.Date between '2024-10-01' and '2024-12-31'
group by cs.coffee_name;

-- 3
select
format_date('%Y-%m', cs.Date) as YearMonth,
round(sum(cs.money),1) as sumAmount
from `itstep-382618`.shopsales.sales_coffee cs
group by YearMonth
order by YearMonth;

-- 4
select
cs.Weekday,
cs.time_of_day,
cs.coffee_name,
round(sum(cs.money),1) as sumAmount
from `itstep-382618`.shopsales.sales_coffee cs
group by cs.Weekday, cs.time_of_day, cs.coffee_name;
select
cs.Weekday,
cs.time_of_day,
cs.coffee_name,
sum(cs.money) as sumAmount,
count(*) as countOrder
from `itstep-382618`.shopsales.sales_coffee cs
group by 1,2,3;
select
cs.Weekday,
cs.time_of_day,
cs.coffee_name,
count(cs.cash_type) as countOrder,
sum(cs.money) as sumAmount
from `itstep-382618`.shopsales.sales_coffee cs
group by cs.Weekday, cs.time_of_day, cs.coffee_name;

-- 5 
select
cs.Weekday,
cs.hour_of_day,
count(*) as countOrder
from `itstep-382618`.shopsales.sales_coffee cs
where cs.Date between '2025-01-01' and '2025-12-31'
group by cs.Weekday, cs.hour_of_day;




