-- Run after loading OULAD and creating the three analytics views.
-- Expected for this dataset: one PASS row per report page.

WITH checks AS (
    SELECT
        'Enrollment Overview' AS report_page,
        SUM(registrations) = 32593
            AND SUM(withdrawals) = 10156
            AND COUNT(*) = 22 AS passed
    FROM STUDENT_ANALYTICS.ANALYTICS.COURSE_WITHDRAWAL_RATES

    UNION ALL

    SELECT
        'First-week Activity',
        SUM(zero_click_regs) = 5658
            AND SUM(clicked_regs) = 23204
            AND COUNT(*) = 22
            AND COUNT_IF(gap_pp > 0) = 20
    FROM STUDENT_ANALYTICS.ANALYTICS.FIRST_WEEK_WITHDRAWAL_BY_OFFERING

    UNION ALL

    SELECT
        'Academic Performance',
        SUM(student_results) = 173912
            AND SUM(scored_results) = 173739
            AND ROUND(SUM(total_score) / NULLIF(SUM(scored_results), 0), 2) = 75.80
    FROM STUDENT_ANALYTICS.ANALYTICS.ASSESSMENT_PERFORMANCE
)
SELECT report_page, IFF(passed, 'PASS', 'FAIL') AS check_result
FROM checks
ORDER BY report_page;