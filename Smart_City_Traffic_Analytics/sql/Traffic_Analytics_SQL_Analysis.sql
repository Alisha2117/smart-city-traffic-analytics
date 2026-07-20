CREATE DATABASE smart_city_traffic;

USE smart_city_traffic;
CREATE TABLE traffic_data (
    holiday VARCHAR(100),
    temp FLOAT,
    rain_1h FLOAT,
    snow_1h FLOAT,
    clouds_all INT,
    weather_main VARCHAR(50),
    weather_description VARCHAR(100),
    date_time DATETIME,
    traffic_volume INT,
    Year INT,
    Month INT,
    Month_Name VARCHAR(20),
    Day INT,
    Day_Name VARCHAR(20),
    Hour INT,
    Weekend BOOLEAN,
    Peak_Hour VARCHAR(20),
    Traffic_Level VARCHAR(20),
    temperature_celsius FLOAT
);
USE smart_city_traffic;
SHOW TABLES;
SELECT COUNT(*) FROM traffic_data;
SELECT COUNT(*) FROM traffic_cleaned;
SELECT * FROM traffic_cleaned
LIMIT 5;
SELECT COUNT(*) AS Total_Records
FROM traffic_cleaned;
SELECT ROUND(AVG(traffic_volume),2) AS Average_Traffic
FROM traffic_cleaned;
SELECT MAX(traffic_volume) AS Highest_Traffic
FROM traffic_cleaned;
SELECT MIN(traffic_volume) AS Lowest_Traffic
FROM traffic_cleaned;
SELECT ROUND(AVG(temperature_celsius),2) AS Average_Temperature
FROM traffic_cleaned;
SELECT DISTINCT weather_main
FROM traffic_cleaned;
SELECT
weather_main,
ROUND(AVG(traffic_volume),2) AS Avg_Traffic
FROM traffic_cleaned
GROUP BY weather_main
ORDER BY Avg_Traffic DESC;
SELECT
weather_description,
ROUND(AVG(traffic_volume),2) AS Avg_Traffic
FROM traffic_cleaned
WHERE weather_main='Rain'
GROUP BY weather_description
ORDER BY Avg_Traffic DESC;
SELECT
weather_description,
ROUND(AVG(traffic_volume),2) AS Avg_Traffic
FROM traffic_cleaned
WHERE weather_main='Rain'
GROUP BY weather_description
ORDER BY Avg_Traffic DESC;
SELECT 
    Hour, ROUND(AVG(traffic_volume), 2) AS Avg_Traffic
FROM
    traffic_cleaned
GROUP BY Hour
ORDER BY Hour;
SELECT
Hour,
ROUND(AVG(traffic_volume),2) AS Avg_Traffic
FROM traffic_cleaned
GROUP BY Hour
ORDER BY Avg_Traffic DESC
LIMIT 5;
SELECT
    Day_Name,
    ROUND(AVG(traffic_volume),2) AS Avg_Traffic
FROM traffic_cleaned
GROUP BY Day_Name
ORDER BY Avg_Traffic DESC;
SELECT
    Month_Name,
    ROUND(AVG(traffic_volume),2) AS Avg_Traffic
FROM traffic_cleaned
GROUP BY Month_Name
ORDER BY Avg_Traffic DESC;
SELECT
    Weekend,
    ROUND(AVG(traffic_volume),2) AS Avg_Traffic
FROM traffic_cleaned
GROUP BY Weekend;
SELECT
    Peak_Hour,
    ROUND(AVG(traffic_volume),2) AS Avg_Traffic
FROM traffic_cleaned
GROUP BY Peak_Hour;
SELECT
    Traffic_Level,
    COUNT(*) AS Total_Records
FROM traffic_cleaned
GROUP BY Traffic_Level
ORDER BY Total_Records DESC;
SELECT
    weather_main,
    MAX(traffic_volume) AS Highest_Traffic
FROM traffic_cleaned
GROUP BY weather_main
ORDER BY Highest_Traffic DESC;
SELECT
    weather_main,
    MIN(traffic_volume) AS Lowest_Traffic
FROM traffic_cleaned
GROUP BY weather_main
ORDER BY Lowest_Traffic;
SELECT
    date_time,
    weather_main,
    traffic_volume
FROM traffic_cleaned
ORDER BY traffic_volume DESC
LIMIT 10;
SELECT
    date_time,
    weather_main,
    traffic_volume
FROM traffic_cleaned
ORDER BY traffic_volume ASC
LIMIT 10;
SELECT
    Month_Name,
    COUNT(*) AS Total_Observations,
    ROUND(AVG(traffic_volume),2) AS Average_Traffic,
    MAX(traffic_volume) AS Maximum_Traffic,
    MIN(traffic_volume) AS Minimum_Traffic
FROM traffic_cleaned
GROUP BY Month_Name
ORDER BY Average_Traffic DESC;
SELECT
    Month_Name,
    COUNT(*) AS Total_Observations,
    ROUND(AVG(traffic_volume),2) AS Average_Traffic,
    MAX(traffic_volume) AS Maximum_Traffic,
    MIN(traffic_volume) AS Minimum_Traffic
FROM traffic_cleaned
GROUP BY Month_Name
ORDER BY Average_Traffic DESC;
SELECT
    weather_main,
    ROUND(AVG(traffic_volume),2) AS Avg_Traffic
FROM traffic_cleaned
GROUP BY weather_main
HAVING AVG(traffic_volume) >
(
    SELECT AVG(traffic_volume)
    FROM traffic_cleaned
);
SELECT
    Year,
    COUNT(*) AS Total_Records
FROM traffic_cleaned
GROUP BY Year
ORDER BY Year;
SELECT
    Month_Name,
    ROUND(AVG(traffic_volume),2) AS Avg_Traffic
FROM traffic_cleaned
GROUP BY Month_Name
ORDER BY Avg_Traffic DESC
LIMIT 5;
SELECT
    weather_main,
    Peak_Hour,
    ROUND(AVG(traffic_volume),2) AS Avg_Traffic
FROM traffic_cleaned
GROUP BY weather_main, Peak_Hour
ORDER BY Avg_Traffic DESC;
SELECT
    Traffic_Level,
    COUNT(*) AS Records
FROM traffic_cleaned
GROUP BY Traffic_Level;
SELECT
    weather_main,
    ROUND(AVG(traffic_volume),2) AS Avg_Traffic,
    RANK() OVER
    (
        ORDER BY AVG(traffic_volume) DESC
    ) AS Traffic_Rank
FROM traffic_cleaned
GROUP BY weather_main;
SELECT
    weather_main,
    ROUND(AVG(traffic_volume),2) AS Avg_Traffic,
    DENSE_RANK() OVER (
        ORDER BY ROUND(AVG(traffic_volume),2) DESC
    ) AS `Dense_Rank`
FROM traffic_cleaned
GROUP BY weather_main;
SELECT
    date_time,
    traffic_volume,
    ROW_NUMBER() OVER
    (
        ORDER BY traffic_volume DESC
    ) AS Row_Num
FROM traffic_cleaned;
SELECT
    date_time,
    traffic_volume,
    LAG(traffic_volume)
    OVER
    (
        ORDER BY date_time
    ) AS Previous_Traffic
FROM traffic_cleaned;
SELECT
    date_time,
    traffic_volume,
    LEAD(traffic_volume)
    OVER
    (
        ORDER BY date_time
    ) AS Next_Traffic
FROM traffic_cleaned;
SELECT
    date_time,
    traffic_volume,
    SUM(traffic_volume)
    OVER
    (
        ORDER BY date_time
    ) AS Running_Total
FROM traffic_cleaned;

SELECT
    date_time,
    traffic_volume,
    AVG(traffic_volume)
    OVER
    (
        ORDER BY date_time
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS Moving_Average
FROM traffic_cleaned;
SELECT
    Year,
    ROUND(AVG(traffic_volume),2) AS Avg_Traffic
FROM traffic_cleaned
GROUP BY Year
ORDER BY Year;
SELECT
    Month_Name,
    SUM(traffic_volume) AS Total_Traffic
FROM traffic_cleaned
GROUP BY Month_Name
ORDER BY Total_Traffic DESC;
SELECT
    weather_main,
    COUNT(*) AS Total_Records
FROM traffic_cleaned
GROUP BY weather_main
ORDER BY Total_Records DESC;
SELECT
    weather_main,
    SUM(traffic_volume) AS Total_Traffic
FROM traffic_cleaned
GROUP BY weather_main
ORDER BY Total_Traffic DESC
LIMIT 5;
SELECT
    Weekend,
    COUNT(*) AS Records,
    ROUND(AVG(traffic_volume),2) AS Avg_Traffic,
    MAX(traffic_volume) AS Max_Traffic,
    MIN(traffic_volume) AS Min_Traffic
FROM traffic_cleaned
GROUP BY Weekend;
SELECT
    Hour,
    weather_main,
    ROUND(AVG(traffic_volume),2) AS Avg_Traffic
FROM traffic_cleaned
GROUP BY Hour, weather_main
ORDER BY Hour;
SELECT
    Traffic_Level,
    COUNT(*) AS Total_Records,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM traffic_cleaned),2) AS Percentage
FROM traffic_cleaned
GROUP BY Traffic_Level;
SELECT
    Day_Name,
    ROUND(AVG(traffic_volume),2) AS Avg_Traffic
FROM traffic_cleaned
GROUP BY Day_Name
ORDER BY Avg_Traffic DESC
LIMIT 1;
SELECT
    Month_Name,
    ROUND(AVG(traffic_volume),2) AS Avg_Traffic
FROM traffic_cleaned
GROUP BY Month_Name
ORDER BY Avg_Traffic DESC
LIMIT 1;
SELECT
    COUNT(*) AS Total_Records,
    ROUND(AVG(traffic_volume),2) AS Average_Traffic,
    MAX(traffic_volume) AS Highest_Traffic,
    MIN(traffic_volume) AS Lowest_Traffic,
    ROUND(AVG(temperature_celsius),2) AS Average_Temperature
FROM traffic_cleaned;


