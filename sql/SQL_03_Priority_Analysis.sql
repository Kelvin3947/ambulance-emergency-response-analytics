SELECT
    priority,
    COUNT(*) AS total_incidents,
    COUNT(response_time_minutes) AS valid_responses,
    ROUND(AVG(response_time_minutes), 2)
        AS avg_response_time,
    MIN(response_time_minutes) AS fastest_response,
    MAX(response_time_minutes) AS slowest_response
FROM dbo.gold_ambulance_performance
GROUP BY priority
ORDER BY priority ASC;
