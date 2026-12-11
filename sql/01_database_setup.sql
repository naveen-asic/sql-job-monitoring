IF DB_ID('ApplicationSupportDB') IS NULL
    CREATE DATABASE ApplicationSupportDB;
GO

USE ApplicationSupportDB;
GO

CREATE TABLE ApplicationLogs (
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    ApplicationName VARCHAR(100),
    Status VARCHAR(20),
    ErrorMessage VARCHAR(255),
    LogTime DATETIME DEFAULT GETDATE()
);

INSERT INTO ApplicationLogs
(ApplicationName, Status, ErrorMessage)
VALUES
('PaymentService','SUCCESS',NULL),
('ReportService','FAILED','Query Timeout'),
('UserService','SUCCESS',NULL),
('BackupService','FAILED','Connection Error'),
('OrderService','SUCCESS',NULL);

CREATE TABLE SupportIncidents (
    IncidentID INT IDENTITY(1,1) PRIMARY KEY,
    LogID INT UNIQUE,
    ApplicationName VARCHAR(100),
    Severity VARCHAR(20),
    Description VARCHAR(255),
    Status VARCHAR(20) DEFAULT 'OPEN',
    CreatedAt DATETIME DEFAULT GETDATE()
);
GO
