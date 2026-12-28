Open in : [Fabric] https://app.fabric.microsoft.com/groups/4c0ee200-aaad-4a36-891a-3386406c7fa1/sqlanalyticsendpoints/a6858002-3dc7-4db6-9dde-52f738c258e4?encodedSqlText=H4sIAAAAAAAAE3WPwWrDMBBE7_oK3XIJ-oHSQ5OoNKWxwSktPQnVWtIFW3K1siB_n0W1E1OIbjuandl31G96-y4kP1ToW3Tgk0G3LhIpSjZh8MbbHmYtwomlvymrDD_YdmDSeZgcqIaIIWI6r_8HtzbBKcTrRwQagifexh5Mj35MQOK5qQ_SfQdF2GWIZl4n-XSUKPZVpRv5Wu-rpWm6tHioxNcVN8wA6OTjggfdnZgJp8TkW8xMWWLyYhSfL7rR7HA2WfM72o65yzEjsXX1wYJbibrZcdnm6x4z120fLiFrBWKNAQAA , [SSMS] https://app.fabric.microsoft.com/groups/4c0ee200-aaad-4a36-891a-3386406c7fa1/sqlanalyticsendpoints/a6858002-3dc7-4db6-9dde-52f738c258e4?ssmsRedirect=1&server=xzvz3flsfe5e3djervphp7glz4-adra4tfnvi3evci2godea3d7ue.datawarehouse.fabric.microsoft.com&database=LH_Ambulance_Analytics&encodedSqlText=H4sIAAAAAAAAE3WPwWrDMBBE7_oK3XIJ-oHSQ5OoNKWxwSktPQnVWtIFW3K1siB_n0W1E1OIbjuandl31G96-y4kP1ToW3Tgk0G3LhIpSjZh8MbbHmYtwomlvymrDD_YdmDSeZgcqIaIIWI6r_8HtzbBKcTrRwQagifexh5Mj35MQOK5qQ_SfQdF2GWIZl4n-XSUKPZVpRv5Wu-rpWm6tHioxNcVN8wA6OTjggfdnZgJp8TkW8xMWWLyYhSfL7rR7HA2WfM72o65yzEjsXX1wYJbibrZcdnm6x4z120fLiFrBWKNAQAA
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
