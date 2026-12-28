Open in : [Fabric] https://app.fabric.microsoft.com/groups/4c0ee200-aaad-4a36-891a-3386406c7fa1/sqlanalyticsendpoints/a6858002-3dc7-4db6-9dde-52f738c258e4?encodedSqlText=H4sIAAAAAAAAE3WPzQ6CMBCE7zxFj2CIB6-eEJCLiilo4qkpdCVN-kPawvNbEBOJcU-Tnflms1V-ytM6QH6so45rRRSVEM8bA51fvHVa3i51uIlQUiGnHRWEq5YzUM5-BwzYXisLxHEJRHI1OLAzNFLBGfn4C4Q9lIXJvfgDxmgXzcFpfAkdO7JKBkdcnhFr9LbTghEqm0FQ1QLpwTy1kZMOCn_mig6P9YvLe0GJsxxP7k-5v5juX3yHEyoiAQAA , [SSMS] https://app.fabric.microsoft.com/groups/4c0ee200-aaad-4a36-891a-3386406c7fa1/sqlanalyticsendpoints/a6858002-3dc7-4db6-9dde-52f738c258e4?ssmsRedirect=1&server=xzvz3flsfe5e3djervphp7glz4-adra4tfnvi3evci2godea3d7ue.datawarehouse.fabric.microsoft.com&database=LH_Ambulance_Analytics&encodedSqlText=H4sIAAAAAAAAE3WPzQ6CMBCE7zxFj2CIB6-eEJCLiilo4qkpdCVN-kPawvNbEBOJcU-Tnflms1V-ytM6QH6so45rRRSVEM8bA51fvHVa3i51uIlQUiGnHRWEq5YzUM5-BwzYXisLxHEJRHI1OLAzNFLBGfn4C4Q9lIXJvfgDxmgXzcFpfAkdO7JKBkdcnhFr9LbTghEqm0FQ1QLpwTy1kZMOCn_mig6P9YvLe0GJsxxP7k-5v5juX3yHEyoiAQAA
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
