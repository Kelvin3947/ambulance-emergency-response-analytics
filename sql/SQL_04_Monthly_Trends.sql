SELECT
    incident_month,
    COUNT(*) AS total_incidents,
    SUM(CASE WHEN priority = 'P1'
        THEN 1 ELSE 0 END) AS priority_1_incidents,
    ROUND(AVG(response_time_minutes), 2)
        AS avg_response_time
FROM dbo.gold_ambulance_performance
GROUP BY incident_month
ORDER BY incident_month ASC;
