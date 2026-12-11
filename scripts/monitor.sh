#!/bin/bash
set -euo pipefail

mkdir -p reports

sudo docker exec -it sql-monitor \
/opt/mssql-tools18/bin/sqlcmd \
-S localhost -U sa -C \
-d ApplicationSupportDB -b -W -s "|" \
-Q "SET NOCOUNT ON;
SELECT IncidentID, ApplicationName,
Severity, Description, Status
FROM SupportIncidents
WHERE Status='OPEN'
ORDER BY CASE Severity
WHEN 'HIGH' THEN 1
WHEN 'MEDIUM' THEN 2
ELSE 3 END;" | tee reports/open_incidents.txt
