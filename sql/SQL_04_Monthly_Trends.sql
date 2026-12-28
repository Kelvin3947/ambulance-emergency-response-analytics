Open in : [Fabric] https://app.fabric.microsoft.com/groups/4c0ee200-aaad-4a36-891a-3386406c7fa1/sqlanalyticsendpoints/a6858002-3dc7-4db6-9dde-52f738c258e4?encodedSqlText=H4sIAAAAAAAAE2WPyw6CMBBF93zF7ARDjLg1LhCqLhQID42rhkfVJrQlpZj49xYMJuJdTWZOzs0k6Ii81AAdyktaEa4wE1w97GHnhVmQmnML3ASUUHmNR6r9AEl2Mj03QXA5oAAaSYWk6gUbmEXObCD6pP3RAXTU4BJQ4A_CkcbO1BrrWt90z3tTkrYRvCVYUUYwo7xTpLVsWFlfuTblzzv-IY1dHJ6gKsTiLuoK56zo6pyXBDdE3oRk_WzsdU0E2-vkcyOMfRT_73WRt34D0RYodjABAAA , [SSMS] https://app.fabric.microsoft.com/groups/4c0ee200-aaad-4a36-891a-3386406c7fa1/sqlanalyticsendpoints/a6858002-3dc7-4db6-9dde-52f738c258e4?ssmsRedirect=1&server=xzvz3flsfe5e3djervphp7glz4-adra4tfnvi3evci2godea3d7ue.datawarehouse.fabric.microsoft.com&database=LH_Ambulance_Analytics&encodedSqlText=H4sIAAAAAAAAE2WPyw6CMBBF93zF7ARDjLg1LhCqLhQID42rhkfVJrQlpZj49xYMJuJdTWZOzs0k6Ii81AAdyktaEa4wE1w97GHnhVmQmnML3ASUUHmNR6r9AEl2Mj03QXA5oAAaSYWk6gUbmEXObCD6pP3RAXTU4BJQ4A_CkcbO1BrrWt90z3tTkrYRvCVYUUYwo7xTpLVsWFlfuTblzzv-IY1dHJ6gKsTiLuoK56zo6pyXBDdE3oRk_WzsdU0E2-vkcyOMfRT_73WRt34D0RYodjABAAA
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
