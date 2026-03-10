CREATE OR REPLACE VIEW stg_applications AS
SELECT
    app_id,
    candidate_id,
    role_level,
    applied_date::DATE AS applied_date,
    decision_date::DATE AS decision_date,
    expected_salary
FROM raw_applications;