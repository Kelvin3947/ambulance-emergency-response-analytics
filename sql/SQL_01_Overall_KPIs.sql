SELECT
    COUNT(*) AS total_incidents,
    COUNT(DISTINCT station_id) AS total_stations,
    COUNT(DISTINCT vehicle_id) AS total_vehicles,
    ROUND(AVG(response_time_minutes), 2)
        AS avg_response_time,
    COUNT(response_time_minutes)
        AS valid_response_records
FROM dbo.gold_ambulance_performance;
