USE msdb;
GO

-- Create application health check job
EXEC sp_add_job
    @job_name=N'Application_Health_Check';

EXEC sp_add_jobstep
    @job_name=N'Application_Health_Check',
    @step_name=N'Check Application Logs',
    @subsystem=N'TSQL',
    @database_name=N'ApplicationSupportDB',
    @command=N'SELECT COUNT(*) FROM dbo.ApplicationLogs;';

EXEC sp_add_jobserver
    @job_name=N'Application_Health_Check';

-- Schedule every five minutes
EXEC sp_add_jobschedule
    @job_name=N'Application_Health_Check',
    @name=N'Health_Check_5_Minutes',
    @freq_type=4,
    @freq_interval=1,
    @freq_subday_type=4,
    @freq_subday_interval=5,
    @active_start_time=000000;

-- Create intentional failure scenario
EXEC sp_add_job
    @job_name=N'Report_Generation';

EXEC sp_add_jobstep
    @job_name=N'Report_Generation',
    @step_name=N'Generate Report',
    @subsystem=N'TSQL',
    @database_name=N'ApplicationSupportDB',
    @command=N'SELECT * FROM dbo.MissingTable;';

EXEC sp_add_jobserver
    @job_name=N'Report_Generation';
GO
