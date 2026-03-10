-- Monthly Active Pipeline

WITH min_max_dates AS (
    -- defining start and end of the timeline with earliest and current month
    SELECT
        DATE_TRUNC('month', MIN(applied_date))::DATE AS start_month,
        DATE_TRUNC('month', CURRENT_DATE)::DATE AS end_month
    FROM dm_hiring_process
),
month_spine AS (
    -- row for the 1st day of every month in the timeline
    SELECT
        GENERATE_SERIES(
            (SELECT start_month FROM min_max_dates),
            (SELECT end_month FROM min_max_dates),
            '1 month'::INTERVAL
        )::DATE AS reporting_month
),
monthly_status AS (
    -- an application is active in a given month if it was applied in or before that month and ( the decision was made in or after that month, or it's still NULL/active )
    SELECT
        ms.reporting_month,
        dm.app_id
    FROM month_spine ms
    JOIN dm_hiring_process dm
        ON DATE_TRUNC('month', dm.applied_date)::DATE <= ms.reporting_month
        AND (
            dm.decision_date IS NULL
            OR DATE_TRUNC('month', dm.decision_date)::DATE >= ms.reporting_month
        )
)

SELECT
    TO_CHAR(reporting_month, 'YYYY-MM') AS month_year,
    COUNT(DISTINCT app_id) AS active_applications_count
FROM monthly_status
GROUP BY reporting_month
ORDER BY reporting_month;