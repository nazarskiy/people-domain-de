-- Cumulative Hires by Source

WITH months AS (
    -- a spine of months starting from the earliest application
    SELECT
        GENERATE_SERIES(
            DATE_TRUNC('year', MIN(applied_date))::DATE,
            DATE_TRUNC('month', CURRENT_DATE)::DATE,
            '1 month'::INTERVAL
        )::DATE AS reporting_month
    FROM dm_hiring_process
),
sources AS (
    SELECT DISTINCT source
    FROM dm_hiring_process
    WHERE source IS NOT NULL
),
spine AS (
    -- cross join
    SELECT
        m.reporting_month,
        s.source
    FROM months m
    CROSS JOIN sources s
),
monthly_hires AS (
    -- hires per source per month
    SELECT
        source,
        DATE_TRUNC('month', decision_date)::DATE AS hire_month,
        COUNT(app_id) AS hires_count
    FROM dm_hiring_process
    WHERE decision_date IS NOT NULL
      -- !!! "where decision_date exists and the outcome implies success" -> 'Success' is defined as getting a decision and passing > 1 interview
      AND total_passed_interviews > 1
    GROUP BY source, DATE_TRUNC('month', decision_date)::DATE
),
joined_data AS (
    SELECT
        sp.reporting_month,
        sp.source,
        COALESCE(mh.hires_count, 0) AS hires_in_month
    FROM spine sp
    LEFT JOIN monthly_hires mh
        ON sp.reporting_month = mh.hire_month
        AND sp.source = mh.source
)
-- cumulative running total
SELECT
    TO_CHAR(reporting_month, 'YYYY-MM') AS month_year,
    source,
    hires_in_month,
    SUM(hires_in_month) OVER (
        PARTITION BY source
        ORDER BY reporting_month
    ) AS cumulative_hires
FROM joined_data
ORDER BY source, reporting_month;