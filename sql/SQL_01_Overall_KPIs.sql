Open in : [Fabric] https://app.fabric.microsoft.com/groups/4c0ee200-aaad-4a36-891a-3386406c7fa1/sqlanalyticsendpoints/a6858002-3dc7-4db6-9dde-52f738c258e4?encodedSqlText=H4sIAAAAAAAAE22NPQuDMBRF9_6KjFqkQ9dOorYIrYKmXUNMXm0gH5JEf3-1CI3gnR6Xe85ri3uR4QOak9XPCkfHGKUt8sZTSYRmgoP2LgkGednissowcp56YTQRPEDWcp-Y4COYhC2xlivRzEQepa9bZMENswiIFwqIEnr04OIEnePfcMnsoFNPNsvw8b4ixCcqBf8LLDBjuTtcm_qBeGdOvZGcUNWNkmoGZAD7NlYt9-ULJrYx-joBAAA , [SSMS] https://app.fabric.microsoft.com/groups/4c0ee200-aaad-4a36-891a-3386406c7fa1/sqlanalyticsendpoints/a6858002-3dc7-4db6-9dde-52f738c258e4?ssmsRedirect=1&server=xzvz3flsfe5e3djervphp7glz4-adra4tfnvi3evci2godea3d7ue.datawarehouse.fabric.microsoft.com&database=LH_Ambulance_Analytics&encodedSqlText=H4sIAAAAAAAAE22NPQuDMBRF9_6KjFqkQ9dOorYIrYKmXUNMXm0gH5JEf3-1CI3gnR6Xe85ri3uR4QOak9XPCkfHGKUt8sZTSYRmgoP2LgkGednissowcp56YTQRPEDWcp-Y4COYhC2xlivRzEQepa9bZMENswiIFwqIEnr04OIEnePfcMnsoFNPNsvw8b4ixCcqBf8LLDBjuTtcm_qBeGdOvZGcUNWNkmoGZAD7NlYt9-ULJrYx-joBAAA
SELECT
    COUNT(*) AS total_incidents,
    COUNT(DISTINCT station_id) AS total_stations,
    COUNT(DISTINCT vehicle_id) AS total_vehicles,
    ROUND(AVG(response_time_minutes), 2)
        AS avg_response_time,
    COUNT(response_time_minutes)
        AS valid_response_records
FROM dbo.gold_ambulance_performance;
