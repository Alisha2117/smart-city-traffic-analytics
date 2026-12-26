-- DuckDB, run from repository root
CREATE OR REPLACE TEMP VIEW observations AS
SELECT * FROM read_csv_auto('Smart_City_Traffic_Analytics/data/cleaned/traffic_cleaned.csv');
SELECT date_time FROM observations GROUP BY date_time HAVING min(traffic_volume) <> max(traffic_volume);
WITH hourly AS (
 SELECT date_time, avg(traffic_volume) AS volume FROM observations GROUP BY date_time
)
SELECT year(date_time) AS yr, isodow(date_time) AS weekday, hour(date_time) AS hour_of_day,
 count(*) AS samples, round(avg(volume),1) AS mean_vehicles,
 quantile_cont(volume,0.95) AS p95
FROM hourly GROUP BY ALL ORDER BY yr, weekday, mean_vehicles DESC;
