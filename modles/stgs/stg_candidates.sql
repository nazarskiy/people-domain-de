CREATE OR REPLACE VIEW stg_candidates AS
SELECT
    candidate_id,
    full_name,
    source,
    profile_created_date::DATE AS profile_created_date
FROM raw_candidates;