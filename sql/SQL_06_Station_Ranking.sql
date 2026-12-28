    SELECT
        station_name,
        COUNT(*) AS total_incidents,
        COUNT(response_time_minutes) AS valid_responses,
        AVG(response_time_minutes) AS avg_response_time
    FROM dbo.gold_ambulance_performance
    GROUP BY station_name
)
SELECT
    station_name,
    total_incidents,
    valid_responses,
    ROUND(avg_response_time, 2) AS avg_response_time,
    DENSE_RANK() OVER (
        ORDER BY avg_response_time ASC
    ) AS response_rank
FROM station_summary
ORDER BY response_rank, station_name;
