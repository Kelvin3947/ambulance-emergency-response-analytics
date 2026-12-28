Open in : [Fabric] https://app.fabric.microsoft.com/groups/4c0ee200-aaad-4a36-891a-3386406c7fa1/sqlanalyticsendpoints/a6858002-3dc7-4db6-9dde-52f738c258e4?encodedSqlText=H4sIAAAAAAAAE31RQU7DMBC8-xU-JijiwJVTSExBQIyctIjTym1MZRHble1U4vc4hkZNE3VP692Z0Yz347l5ws5zL40G1yvF7Q_Oa5wgHKomr6RoYjvUCae5Etk4Lei6apKbdKB543kHUu9kK7R3lyAr3MFoJ8BLJUBJ3XvhIvHIO9nCaX9GzDerKzR-3MNkG3mPjL7hdmtu96Zrgatt33G9E3AQ9stYNfQRt2J0_Y4fPifBUIrOYs8jL0ZctB_UqzKZWczw3bL3P1ZJqpoAy6uXJMV0Q9j_LYairAzvYHjGDYJFhEXpcWW5_kbxOy5ujEapCTabBL7_BWnI2PUeAgAA , [SSMS] https://app.fabric.microsoft.com/groups/4c0ee200-aaad-4a36-891a-3386406c7fa1/sqlanalyticsendpoints/a6858002-3dc7-4db6-9dde-52f738c258e4?ssmsRedirect=1&server=xzvz3flsfe5e3djervphp7glz4-adra4tfnvi3evci2godea3d7ue.datawarehouse.fabric.microsoft.com&database=LH_Ambulance_Analytics&encodedSqlText=H4sIAAAAAAAAE31RQU7DMBC8-xU-JijiwJVTSExBQIyctIjTym1MZRHble1U4vc4hkZNE3VP692Z0Yz347l5ws5zL40G1yvF7Q_Oa5wgHKomr6RoYjvUCae5Etk4Lei6apKbdKB543kHUu9kK7R3lyAr3MFoJ8BLJUBJ3XvhIvHIO9nCaX9GzDerKzR-3MNkG3mPjL7hdmtu96Zrgatt33G9E3AQ9stYNfQRt2J0_Y4fPifBUIrOYs8jL0ZctB_UqzKZWczw3bL3P1ZJqpoAy6uXJMV0Q9j_LYairAzvYHjGDYJFhEXpcWW5_kbxOy5ujEapCTabBL7_BWnI2PUeAgAA
WITH station_summary AS (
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
