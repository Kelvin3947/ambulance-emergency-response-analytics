SELECT
    station_name,
    region,
    COUNT(*) AS total_incidents,
    COUNT(response_time_minutes) AS valid_responses,
    ROUND(AVG(response_time_minutes), 2)
        AS avg_response_time
FROM dbo.gold_ambulance_performance
GROUP BY station_name, region
ORDER BY avg_response_time ASC;
