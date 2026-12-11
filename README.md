# SQL Job Monitoring and Application Support

## Project Overview
A hands-on application support lab designed to
simulate SQL job monitoring, failure troubleshooting,
incident management, and operational reporting.

## Technologies
- Microsoft SQL Server 2022
- SQL Server Agent
- T-SQL
- Linux / Ubuntu
- Bash Shell Scripting
- Docker
- Git

## Key Features
- SQL Agent job creation and execution
- Scheduled health checks every 5 minutes
- SQL job failure detection and troubleshooting
- Root cause analysis of SQL Error 208
- Job recovery and execution verification
- Severity-based incident classification
- Duplicate incident prevention
- Ad-hoc SQL reporting queries
- Shell-based monitoring and alert logging

## Project Results
- 5 simulated application service records
- 3 successful application records
- 2 failed application records
- 2 SQL Server Agent jobs configured
- 1 SQL job failure reproduced and resolved
- 2 support incidents generated
- 1 high-severity alert generated

## Failure Troubleshooting
Error: SQL Server Error 208 - Invalid object name.

Root Cause:
The report generation job referenced a missing table.

Resolution:
Updated the SQL Agent job step to reference the
correct ApplicationLogs table and restarted the job.

Result:
Successful execution verified through job history.

## Project Structure
- sql/ - Database, SQL jobs and incident queries
- scripts/ - Monitoring and alert scripts
- logs/ - Sample alert logs
- reports/ - Sample incident reports

## Usage
For a fresh SQL Server 2022 lab with Agent enabled:

1. Execute sql/01_database_setup.sql.
2. Execute sql/02_agent_jobs.sql.
3. Start Report_Generation and wait for failure.
4. Execute sql/03_job_recovery.sql.
5. Verify successful job execution in job history.
6. Execute sql/04_incident_management.sql.
7. Run bash scripts/monitor.sh.
8. Run bash scripts/alert.sh.

## Limitations
This is a local development lab using simulated data.
The monitoring and alert scripts are manually invoked.
The SQL setup scripts are intended for a fresh lab.
No production systems or real customer data are used.
