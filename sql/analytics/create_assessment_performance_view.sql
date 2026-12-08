-- Each row represents one assessment type within one module and presentation.
-- Across offerings, calculate average score as SUM(total_score) / NULLIF(SUM(scored_results), 0).

create or replace view STUDENT_ANALYTICS.ANALYTICS.ASSESSMENT_PERFORMANCE(
	CODE_MODULE,
	CODE_PRESENTATION,
	ASSESSMENT_TYPE,
	DEFINED_ASSESSMENTS,
	STUDENT_RESULTS,
	SCORED_RESULTS,
	TOTAL_SCORE
) as
SELECT
    a.code_module,
    a.code_presentation,
    a.assessment_type,
    COUNT(DISTINCT a.id_assessment) AS defined_assessments,
    COUNT(s.id_assessment) AS student_results,
    COUNT(TRY_TO_DOUBLE(s.score)) AS scored_results,
    SUM(TRY_TO_DOUBLE(s.score)) AS total_score
FROM STUDENT_ANALYTICS.RAW.ASSESSMENTS AS a
LEFT JOIN STUDENT_ANALYTICS.RAW.STUDENT_ASSESSMENT AS s
    ON a.id_assessment = s.id_assessment
GROUP BY
    a.code_module,
    a.code_presentation,
    a.assessment_type;