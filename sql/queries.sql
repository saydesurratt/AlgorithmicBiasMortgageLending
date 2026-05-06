-- =====================================================
--QUERY 1
-- Female Loan Approval Summary
-- Analyzes approval patterns for female applicants
-- by education, marital status, and property area.
-- =====================================================

WITH female_summary AS (
    SELECT
        INITCAP(TRIM(education)) AS education,
        INITCAP(TRIM(property_area)) AS property_area,
        INITCAP(TRIM(married)) AS married,

        COUNT(*) AS total_women_applied,

        SUM(
            CASE
                WHEN loan_status = 'Y' THEN 1
                ELSE 0
            END
        ) AS total_women_approved

    FROM loan.loan_train

    WHERE LOWER(TRIM(gender)) = 'female'

    GROUP BY
        INITCAP(TRIM(education)),
        INITCAP(TRIM(property_area)),
        INITCAP(TRIM(married))
)

SELECT
    education,
    married,
    property_area,

    total_women_applied,
    total_women_approved,

    ROUND(
        100.0 * total_women_approved
        / NULLIF(total_women_applied, 0),
        2
    ) AS approval_rate_pct,

    ROUND(
        100.0 * total_women_approved
        / SUM(total_women_approved)
            OVER (
                PARTITION BY education, married
            ),
        2
    ) AS pct_within_education_marriage

FROM female_summary

ORDER BY
    education,
    married,
    pct_within_education_marriage DESC;



-- =====================================================
-- QUERY 2
-- Gender Comparison Loan Approval Analysis
-- Compares male vs female approval patterns
-- across education, marital status, and region.
-- =====================================================

WITH gender_summary AS (
    SELECT
        INITCAP(TRIM(gender)) AS gender,
        INITCAP(TRIM(education)) AS education,
        INITCAP(TRIM(property_area)) AS property_area,
        INITCAP(TRIM(married)) AS married,

        COUNT(*) AS total_applied,

        SUM(
            CASE
                WHEN loan_status = 'Y' THEN 1
                ELSE 0
            END
        ) AS total_approved

    FROM loan.loan_train

    WHERE LOWER(TRIM(gender)) IN ('male', 'female')

    GROUP BY
        INITCAP(TRIM(gender)),
        INITCAP(TRIM(education)),
        INITCAP(TRIM(property_area)),
        INITCAP(TRIM(married))
)

SELECT
    gender,
    education,
    married,
    property_area,

    total_applied,
    total_approved,

    ROUND(
        100.0 * total_approved
        / NULLIF(total_applied, 0),
        2
    ) AS approval_rate_pct,

    ROUND(
        100.0 * total_approved
        / SUM(total_approved)
            OVER (
                PARTITION BY gender, education, married
            ),
        2
    ) AS pct_within_gender_group

FROM gender_summary

ORDER BY
    gender,
    education,
    married,
    pct_within_gender_group DESC;
