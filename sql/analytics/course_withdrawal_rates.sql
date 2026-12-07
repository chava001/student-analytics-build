CREATE SCHEMA IF NOT EXISTS STUDENT_ANALYTICS.ANALYTICS;

CREATE OR REPLACE VIEW STUDENT_ANALYTICS.ANALYTICS.COURSE_WITHDRAWAL_RATES AS
SELECT
    code_module,
    code_presentation,
    COUNT(*) AS registrations,
    COUNT(CASE WHEN final_result = 'Withdrawn' THEN 1 END) AS withdrawals,
    ROUND(100.0 * withdrawals / registrations, 2) AS withdrawal_rate_pct
FROM STUDENT_ANALYTICS.RAW.STUDENT_INFO
GROUP BY code_module, code_presentation;