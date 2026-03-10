CREATE OR REPLACE VIEW stg_interviews AS
WITH deduplicated AS (
    SELECT
        interview_id,
        app_id,
        interview_date::DATE AS interview_date,
        outcome,
        ROW_NUMBER() OVER (PARTITION BY app_id, interview_date ORDER BY interview_id DESC) as row_num
    FROM raw_interviews
)
SELECT
    interview_id,
    app_id,
    interview_date,
    outcome
FROM deduplicated
WHERE row_num = 1;