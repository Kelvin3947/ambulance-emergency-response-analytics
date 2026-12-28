SELECT
    i.incident_id,
    s.station_name,
    s.region,
    v.vehicle_type,
    i.priority,
    i.incident_category,
    i.response_time_minutes
FROM dbo.silver_incidents AS i
INNER JOIN dbo.silver_stations AS s
    ON i.station_id = s.station_id
INNER JOIN dbo.silver_vehicles AS v
    ON i.vehicle_id = v.vehicle_id
WHERE i.data_quality_status = 'Valid'
ORDER BY i.response_time_minutes ASC;
