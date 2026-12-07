-- Question: Among registrations eligible on day 7, how did later
-- withdrawal rates differ by recorded clicks during days 0 through 6?
-- Unit of analysis: one student registration in one course offering.
-- Validation: 28,862 eligible registrations and 6,624 later withdrawals.

WITH eligible_registrations AS (
    SELECT
        r.id_student,
        r.code_module,
        r.code_presentation,
        s.final_result
    FROM STUDENT_ANALYTICS.RAW.STUDENT_REGISTRATION AS r
    JOIN STUDENT_ANALYTICS.RAW.STUDENT_INFO AS s
        ON  r.id_student        = s.id_student
        AND r.code_module       = s.code_module
        AND r.code_presentation = s.code_presentation
    WHERE TRY_TO_NUMBER(r.date_registration) <= 0
      AND (
            TRY_TO_NUMBER(r.date_unregistration) >= 7
            OR (r.date_unregistration = '?' AND s.final_result <> 'Withdrawn')
          )
),
first_week_activity AS (
    SELECT
        id_student,
        code_module,
        code_presentation,
        SUM(TO_NUMBER(sum_click)) AS clicks
    FROM STUDENT_ANALYTICS.RAW.STUDENT_VLE
    WHERE TO_NUMBER(date) BETWEEN 0 AND 6
    GROUP BY id_student, code_module, code_presentation
)
SELECT
    CASE WHEN COALESCE(a.clicks, 0) > 0 THEN 'At least one click'
         ELSE 'Zero clicks'
    END AS activity_group,
    COUNT(*) AS eligible_registrations,
    COUNT_IF(r.final_result = 'Withdrawn') AS later_withdrawals,
    ROUND(100.0 * COUNT_IF(r.final_result = 'Withdrawn') / COUNT(*), 2)
        AS later_withdrawal_rate_pct
FROM eligible_registrations AS r
LEFT JOIN first_week_activity AS a
    ON  r.id_student        = a.id_student
    AND r.code_module       = a.code_module
    AND r.code_presentation = a.code_presentation
GROUP BY activity_group
ORDER BY later_withdrawal_rate_pct DESC;