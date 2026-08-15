create database airplane_db;
use airplane_db;

select*from airplane;

select*
from airplane
where year = 2022;

select count(*)
from airplane;

-- 1  Which carrier has the highest delay rate?
SELECT Carrier_Name, concat (round( AVG(`Delay Ratio %`)*100,2),'%')
 AS avg_delay_rate
FROM airplane
GROUP BY Carrier_Name
ORDER BY avg_delay_rate DESC
LIMIT 1;
-- 2 Which airport has the highest cancellation rate?
SELECT Airport_Name, concat(round( avg(Cancel_Rate) *100,2),'%')
AS avg_cancel_rate
FROM airplane
GROUP BY Airport_Name
ORDER BY avg_cancel_rate DESC
LIMIT 1;

-- 3 Which month has the highest number of delayed flights?
select month ,sum(Delayed_Flights_Count)
AS total_delayed_flights 
from airplane
group by month
order by total_delayed_flights desc
limit 1;


-- 4 What are the top 10 airports by average delay?
select Airport_Name, avg(arr_delay) 
AS avg_delay_minutes
FROM airplane
group by  Airport_Name
order by avg_delay_minutes desc
limit 10;


-- 5 Which airport size has the highest delay rate?
SELECT Airport_size, AVG(`Delay Ratio %`) 
AS avg_delay_rate
FROM airplane
GROUP BY Airport_size
ORDER BY avg_delay_rate DESC
LIMIT 1;



-- 6 What is the most common delay cause
SELECT 'Carrier Delay' AS delay_cause, SUM(Carrier_Delay) AS total_minutes FROM airplane
UNION ALL
SELECT 'Weather Delay', SUM(Weather_Delay) FROM airplane
UNION ALL
SELECT 'NAS Delay', SUM(Nas_Delay) FROM airplane
UNION ALL
SELECT 'Security Delay', SUM(Security_Delay) FROM airplane
UNION ALL
SELECT 'Late Aircraft Delay', SUM(Late_Aircraft_Delay) FROM airplane
ORDER BY total_minutes DESC
LIMIT 1;


-- 7 Which carrier has the highest total delay minutes?
SELECT Carrier_Name, SUM(Arr_Delay) AS total_delay_minutes
FROM airplane
GROUP BY Carrier_Name
ORDER BY total_delay_minutes DESC
LIMIT 1;

-- 8 Which quarter has the worst performance?
SELECT Quarter,concat(round( AVG(`Delay Ratio %`) * 100,2),'%')
AS avg_delay_rate
FROM airplane
GROUP BY Quarter
ORDER BY avg_delay_rate DESC
LIMIT 1;

 -- 9 Which airports have high traffic but low delay rate?
 SELECT Airport_Name, SUM(Total_Arrival_Flights)
 AS total_traffic, 
 AVG(`Delay Ratio %`)
 AS avg_delay_rate
FROM airplane
GROUP BY Airport_Name
HAVING total_traffic > 10000 AND avg_delay_rate < 0.20
ORDER BY total_traffic DESC;

-- 10 Which carriers improved the most year-over-year?

SELECT 
    c2024.Carrier_Name,
    CONCAT(ROUND(c2024.rate_2024 * 100, 2), '%') AS rate_2024,
    CONCAT(ROUND(c2025.rate_2025 * 100, 2), '%') AS rate_2025,
    CONCAT(ROUND((c2024.rate_2024 - c2025.rate_2025) * 100, 2), '%') AS improvement
FROM 
    (SELECT Carrier_Name, AVG(`Delay Ratio %`) AS rate_2024 FROM airplane WHERE Year = 2024 GROUP BY Carrier_Name) c2024
JOIN 
    (SELECT Carrier_Name, AVG(`Delay Ratio %`) AS rate_2025 FROM airplane WHERE Year = 2025 GROUP BY Carrier_Name) c2025
ON c2024.Carrier_Name = c2025.Carrier_Name
ORDER BY (c2024.rate_2024 - c2025.rate_2025) DESC
LIMIT 1;