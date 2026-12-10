INSERT INTO CONFIGURATION.[pipeline_run_status]
    (id, pipeline_name, is_last_run_completed, added_by, added_on)
VALUES
    (1, 'file_data_master_pl', 1, 'System', CURRENT_TIMESTAMP);

SELECT TOP 10 *
FROM CONFIGURATION.[pipeline_run_status]
WHERE pipeline_name = 'file_data_master_pl'
ORDER BY added_on DESC;

UPDATE CONFIGURATION.[pipeline_run_status]
SET is_last_run_completed = 1
WHERE pipeline_name = 'file_data_master_pl';
