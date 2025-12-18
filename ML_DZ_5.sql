-- 1
SELECT *
FROM (
  SELECT 
    sc.Weekday,
    sc.Time_of_Day,
    sc.money
  FROM `itstep-382618`.shopsales.sales_coffee AS sc
)
PIVOT (
  SUM(money) FOR Time_of_Day IN ('Morning', 'Afternoon', 'Evening', 'Night')
)
ORDER BY Weekday;

-- 2
SELECT *
FROM (
  SELECT 
    sc.hour_of_day,
    sc.Time_of_Day,
    sc.coffee_name
  FROM `itstep-382618`.shopsales.sales_coffee AS sc
)
PIVOT (
  COUNT(coffee_name) FOR Time_of_Day IN ('Morning', 'Afternoon', 'Evening', 'Night')
)
ORDER BY hour_of_day;

--3
SELECT *
FROM (
  SELECT 
    CASE 
      WHEN sc.Month_name IN ('Jan','Feb','Mar','Apr','May','Jun') THEN '2025'
      ELSE '2024'
    END AS year,
    sc.Month_name,
    ROUND(sc.money, 2) AS money
  FROM `itstep-382618`.shopsales.sales_coffee AS sc
)
PIVOT (
  SUM(money) FOR Month_name IN ('Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec')
)
ORDER BY year;

-- 4
WITH joined AS (
  SELECT 
    sc.coffee_name,
    td.Bank_name,
    sc.money
 FROM `itstep-382618`.shopsales.sales_coffee AS sc
  INNER JOIN `itstep-382618`.shopsales.lib_td AS td
    ON UPPER(sc.Time_of_Day) = UPPER(td.Time_of_Day)
)
, pivoted AS (
  SELECT *
  FROM joined
  PIVOT(
    SUM(money) FOR Bank_name IN ('MonoBank', 'PrivatBank', 'Oschad', 'Raiffeisen', 'PUMB')
  )
)
SELECT
  coffee_name,
  ROUND(`MonoBank`,2) AS MonoBank,
  ROUND(`PrivatBank`,2) AS PrivatBank,
  ROUND(`Oschad`,2) AS Oschad,
  ROUND(`Raiffeisen`,2) AS Raiffeisen,
  ROUND(`PUMB`,2) AS PUMB
FROM pivoted
ORDER BY coffee_name;




SELECT column_name, data_type
FROM `itstep-382618.shopsales.INFORMATION_SCHEMA.COLUMNS`
WHERE table_name = 'lib_td';







--5
-- Объедините таблицы sales_coffee и lib_td, а затем сделайте сводную таблицу по id (из таблицы lib_td) 
-- и годом (из таблице sales_coffee), сгруппируйте её по сумме money.

WITH joined_bank AS (
  SELECT 
    sc.coffee_name,
    td.Bank_name,
    sc.money
  FROM `itstep-382618`.shopsales.sales_coffee AS sc
  INNER JOIN `itstep-382618`.shopsales.lib_td AS td
    ON UPPER(sc.Time_of_Day) = UPPER(td.Time_of_Day)
)
, pivoted AS (
  SELECT *
  FROM joined_bank
  PIVOT(
    SUM(money) FOR Bank_name IN ('MonoBank', 'PrivatBank', 'Oschad', 'Raiffeisen', 'PUMB')
  )
)
SELECT
  coffee_name,
  ROUND(`MonoBank`,2) AS MonoBank,
  ROUND(`PrivatBank`,2) AS PrivatBank,
  ROUND(`Oschad`,2) AS Oschad,
  ROUND(`Raiffeisen`,2) AS Raiffeisen,
  ROUND(`PUMB`,2) AS PUMB
FROM pivoted
ORDER BY coffee_name;






