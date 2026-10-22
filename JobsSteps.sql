SELECT job_name = j.name,
       s.step_id,
       s.step_name,
                   s.subsystem,
                   s.command,
                   s.database_name,
                   s.last_run_date,
                   s.last_run_time,
                   s.last_run_duration,
       j.date_modified
  FROM msdb.dbo.sysjobs AS j
  INNER JOIN msdb.dbo.sysjobsteps AS s
  ON j.job_id = s.job_id