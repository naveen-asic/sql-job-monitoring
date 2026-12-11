USE ApplicationSupportDB;
GO

-- Generate incidents from failed application logs
INSERT INTO SupportIncidents
(LogID, ApplicationName, Severity, Description)
SELECT
    L.LogID,
    L.ApplicationName,
    CASE
        WHEN L.ErrorMessage LIKE '%Connection%' THEN 'HIGH'
        WHEN L.ErrorMessage LIKE '%Timeout%' THEN 'MEDIUM'
        ELSE 'LOW'
    END,
    L.ErrorMessage
FROM ApplicationLogs L
WHERE L.Status = 'FAILED'
AND NOT EXISTS (
    SELECT 1 FROM SupportIncidents I
    WHERE I.LogID = L.LogID
);

-- View open incidents
SELECT IncidentID, ApplicationName,
       Severity, Description, Status
FROM SupportIncidents
WHERE Status = 'OPEN';

-- Generate ad-hoc application status report
SELECT Status, COUNT(*) AS Total
FROM ApplicationLogs
GROUP BY Status;

-- Generate incident severity report
SELECT Severity, COUNT(*) AS Total
FROM SupportIncidents
GROUP BY Severity;
GO
