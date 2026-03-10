-- Data Mart Layer: dm_hiring_process
-- depends on: stg_applications, stg_candidates, stg_interviews
CREATE OR REPLACE VIEW dm_hiring_process AS
WITH passed_interviews AS (
    SELECT
        app_id,
        COUNT(*) AS total_passed_interviews
    FROM stg_interviews
    WHERE outcome = 'Passed'
    GROUP BY app_id
)
SELECT
    a.app_id,
    c.full_name AS candidate_name,
    c.source,
    a.applied_date,
    a.decision_date,
    -- Time to decision
    (a.decision_date - a.applied_date) AS time_to_decision_days,
    COALESCE(pi.total_passed_interviews, 0) AS total_passed_interviews
FROM stg_applications a
JOIN stg_candidates c
    ON a.candidate_id = c.candidate_id
LEFT JOIN passed_interviews pi
    ON a.app_id = pi.app_id;