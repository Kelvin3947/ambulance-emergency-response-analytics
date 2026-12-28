Open in : [Fabric] https://app.fabric.microsoft.com/groups/4c0ee200-aaad-4a36-891a-3386406c7fa1/sqlanalyticsendpoints/a6858002-3dc7-4db6-9dde-52f738c258e4?encodedSqlText=H4sIAAAAAAAAE32QPQ-CMBCGd35FRzDEwdUJAYmJgAE0OjUFCmlSWtIWjP_egkhwkJvu433ey13qn303M4COVhAuiHrZY-XG1ygzNxZwUqC4QhQSVpASMyWXAoFly5nEUJEGw4awTmE5Qj2ipITf-QQlGvJM5xb8AW2ws0bhENoE9TX8UX5swlO0srlCUqdqBifGua8wkvLnkjGOSRyCMufbmtMSoibvKGIFhi0WFRfNkBuBPucCDo_5dUaceH6y7Ghvd_8GBN7JsGUBAAA , [SSMS] https://app.fabric.microsoft.com/groups/4c0ee200-aaad-4a36-891a-3386406c7fa1/sqlanalyticsendpoints/a6858002-3dc7-4db6-9dde-52f738c258e4?ssmsRedirect=1&server=xzvz3flsfe5e3djervphp7glz4-adra4tfnvi3evci2godea3d7ue.datawarehouse.fabric.microsoft.com&database=LH_Ambulance_Analytics&encodedSqlText=H4sIAAAAAAAAE32QPQ-CMBCGd35FRzDEwdUJAYmJgAE0OjUFCmlSWtIWjP_egkhwkJvu433ey13qn303M4COVhAuiHrZY-XG1ygzNxZwUqC4QhQSVpASMyWXAoFly5nEUJEGw4awTmE5Qj2ipITf-QQlGvJM5xb8AW2ws0bhENoE9TX8UX5swlO0srlCUqdqBifGua8wkvLnkjGOSRyCMufbmtMSoibvKGIFhi0WFRfNkBuBPucCDo_5dUaceH6y7Ghvd_8GBN7JsGUBAAA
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
