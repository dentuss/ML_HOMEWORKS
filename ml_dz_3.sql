--1
select
    sc.*,
    lcn.*
from `itstep-382618`.shopsales.sales_coffee as sc
left join `itstep-382618`.shopsales.lib_cn as lcn
    on sc.coffee_name = lcn.coffee_name;
select
    sc.*,
    lcn.*
from `itstep-382618`.shopsales.sales_coffee sc
inner join `itstep-382618`.shopsales.lib_cn lcn
    on sc.coffee_name = lcn.coffee_name;

--2 
select
sc.*,
lcn.volume_ml,
ltd.Bank_name,
ltd.money
from `itstep-382618`.shopsales.sales_coffee sc
left join `itstep-382618`.shopsales.lib_cn lcn
on sc.coffee_name = lcn.coffee_name
left join `itstep-382618`.shopsales.lib_td ltd
on sc.Bank_name = ltd.Bank_name;

--3
select
sc.Date,
sc.coffee_name,
sum(lcn.volume_ml) as totalVolume
from `itstep-382618`.shopsales.sales_coffee sc
left join `itstep-382618`.shopsales.lib_cn lcn
on sc.coffee_name = lcn.coffee_name
group by sc.Date, sc.coffee_name;

--4
select
sc.Date,
sc.Bank_name,
count(*) as countOrders
from `itstep-382618`.shopsales.sales_coffee sc
left join `itstep-382618`.shopsales.lib_td ltd
on sc.Bank_name = ltd.Bank_name
group by sc.Date, sc.Bank_name;

--5 
select
sc.Date,
sc.Bank_name,
sc.coffee_name,
count(*) as countOrders,
sum(ltd.money) as totalMoney
from `itstep-382618`.shopsales.sales_coffee sc
left join `itstep-382618`.shopsales.lib_td ltd
on sc.Bank_name = ltd.Bank_name
group by sc.Date, sc.Bank_name, sc.coffee_name;

--6 
select
sc.Date,
sc.Bank_name,
count(*) as countOrders,
sum(ltd.money) as totalMoney
from `itstep-382618`.shopsales.sales_coffee sc
left join `itstep-382618`.shopsales.lib_td ltd
on sc.Bank_name = ltd.Bank_name
where sc.Date between '2025-01-01' and '2025-12-31' and sc.Weekday = 'Sat'
group by sc.Date, sc.Bank_name;