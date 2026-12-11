USE msdb;
GO

-- Inspect job failure history
SELECT TOP 10 step_name, run_status, message
FROM dbo.sysjobhistory
WHERE job_id = (
    SELECT job_id FROM dbo.sysjobs
    WHERE name='Report_Generation'
)
ORDER BY instance_id DESC;

-- Resolve SQL Error 208
EXEC sp_update_jobstep
    @job_name=N'Report_Generation',
    @step_id=1,
    @command=N'SELECT * FROM dbo.ApplicationLogs;';

-- Restart the corrected job
EXEC sp_start_job
    @job_name=N'Report_Generation';
GO
