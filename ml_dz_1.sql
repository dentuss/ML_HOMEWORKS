--1
--SQL-запрос `itstep-382618.shopsales.sales_coffee` при условии “Afternoon”.
select *
from `itstep-382618`.shopsales.sales_coffee as cs
where cs.Time_of_Day = "Afternoon"
select *
from `itstep-382618`.shopsales.sales_coffee as cs
where cs.Time_of_Day in (select "Afternoon")
--2
--SQL-запрос Weekday, coffee_name для “Afternoon” и “Morning”.
select 
cs.Weekday
,cs.coffee_name
from `itstep-382618`.shopsales.sales_coffee as cs
where cs.Time_of_Day in ("Afternoon", "Morning")
select 
cs.Weekday
,cs.coffee_name
from `itstep-382618`.shopsales.sales_coffee as cs
where cs.Time_of_Day = "Afternoon" or Time_of_Day = "Morning"
--3
--SQL-запрос “Night” 
select 
count(*) as totalRows
from `itstep-382618`.shopsales.sales_coffee as cs
where cs.Time_of_Day = "Night"

select count(1) as totalRows
from `itstep-382618`.shopsales.sales_coffee as cs
where cs.Time_of_Day = "Night"
--4
--SQL-запрос “Afternoon” и “Night”, для coffee_name “Cortado” за месяц Май
select 
round(sum(cs.money), 2) as totalSum
from `itstep-382618`.shopsales.sales_coffee as cs
where cs.coffee_name = "Cortado"
and cs.Time_of_Day in ("Afternoon", "Night")
and cs.Date between "2025-05-01" and "2025-05-31" 
select 
round(sum(cs.money), 2) as totalSum
from `itstep-382618`.shopsales.sales_coffee as cs
where cs.coffee_name = "Cortado"
and (cs.Time_of_Day = "Afternoon" or cs.Time_of_Day = "Night")
and cs.Date >= "2025-05-01" and cs.Date <= "2025-05-31"
 --5
--Напишите SQL-запрос, который покажет сумму заказов, при условии “Morning”, в дни “Fri”, “Sat”, “Sun” и месяц “Dec” для “Hot Chocolate”.
select 
round(sum(cs.money), 2) as totalSum
from `itstep-382618`.shopsales.sales_coffee as cs
where cs.coffee_name = "Hot Chocolate"
and cs.Time_of_Day = "Morning"
and cs.Weekday in ("Fri", "Sat", "Sun")
and cs.Date between "2025-12-01" and "2025-12-31"
select 
round(sum(cs.money), 2) as totalSum
from `itstep-382618`.shopsales.sales_coffee as cs
where cs.coffee_name = "Hot Chocolate"
and cs.Time_of_Day = "Morning"
and (cs.Weekday = "Fri" or cs.Weekday = "Sat" or cs.Weekday = "Sun")
and cs.Date >= "2025-12-01" and cs.Date <= "2025-12-31"



