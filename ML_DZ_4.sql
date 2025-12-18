-- 1
SELECT *
FROM `itstep-382618`.shopsales.sales_coffee AS sc
WHERE sc.Weekday IN (
    SELECT Weekday
    FROM (
        SELECT Weekday, SUM(money) AS total_money
        FROM `itstep-382618`.shopsales.sales_coffee
        GROUP BY Weekday
    ) AS tbl1
    WHERE total_money > 30000
)

-- 2
SELECT t.*, td.*
FROM (
    SELECT
        sc.Time_of_Day,
        SUM(sc.money) AS total_money
    FROM `itstep-382618`.shopsales.sales_coffee AS sc
    GROUP BY sc.Time_of_Day
) AS t
LEFT JOIN `itstep-382618`.shopsales.lib_td AS td
ON t.Time_of_Day = td.Time_of_Day

-- 3
SELECT *
FROM (
    SELECT
        FORMAT_DATE('%m', DATE(sc.date)) AS month,
        COUNT(sc.coffee_name) AS total_orders
    FROM `itstep-382618`.shopsales.sales_coffee as sc
    WHERE sc.coffee_name = 'Latte'
    GROUP BY month
) as tbl1

-- 4
SELECT *
FROM (
    SELECT
        sc.coffee_name,
        COUNT(*) AS order_count,
        SUM(sc.money) AS total_money
    FROM `itstep-382618`.shopsales.sales_coffee as sc
    WHERE sc.money > 30
    GROUP BY sc.coffee_name
) as tbl1

