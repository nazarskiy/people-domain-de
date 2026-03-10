-- Data Quality Test
-- if rows are returned, it means an interview was logged before the application date.

SELECT
    i.interview_id,
    i.app_id,
    i.interview_date,
    a.applied_date
FROM stg_interviews i
JOIN stg_applications a
    ON i.app_id = a.app_id
WHERE i.interview_date < a.applied_date;