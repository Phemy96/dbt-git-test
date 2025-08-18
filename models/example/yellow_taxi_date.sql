-- models/example/yellow_taxi_date.sql
-- (optional) configure materialization
-- {{ config(materialized='table') }}

WITH yellow_taxi_dates AS (
  SELECT
    DATE(tpep_pickup_datetime) AS trip_date
  FROM `mimetic-pursuit-435216-d3.dbt_fotitolaiye.yellow_taxi`
)
SELECT
  trip_date,
  COUNT(*) AS total_trips
FROM yellow_taxi_dates
GROUP BY trip_date
ORDER BY trip_date