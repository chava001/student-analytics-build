# Student Engagement and Course Withdrawal Analysis

I used Snowflake SQL and Power BI to analyze 28,862 eligible course registrations. The later withdrawal rate was 10.85 percentage points higher for registrations with no recorded first-week clicks than for those with at least one click.

This project uses the Open University Learning Analytics Dataset (OULAD) to explore two questions:

- Which course offerings had the highest withdrawal rates?
- How did early online activity differ between students who withdrew and those who completed a course?

## Explore the report

[Download the Power BI report](reports/Student%20Analytics.pbix) and open it in Power BI Desktop. The saved report includes the imported data for all three pages.

- **Enrollment Overview** — Select a course offering to see its registrations, withdrawals, and withdrawal rate.
- **First-week Activity** — Compare later withdrawal rates for registrations with zero recorded clicks and those with at least one click during days 0–6.
- **Academic Performance** — Select a course offering and assessment type to see its average recorded score and the number of scores behind it.

## Validate the results

After loading the OULAD data into Snowflake and creating the analytics views, run
[the report validation query](sql/validation/validate_report_views.sql).
For this dataset, the expected result is one `PASS` row per report page.

## Getting the data

Download [OULAD from UCI](https://archive.ics.uci.edu/dataset/349/open+university+learning+analytics+dataset) and extract the files into `data/raw/oulad/`.


## Enrollment overview

Across 22 course offerings, 10,156 of 32,593 registrations ended in withdrawal (31.16%).
Each registration represents one student in one course offering.

![Enrollment overview showing registration totals, withdrawals, and withdrawal rates by course offering](reports/enrollment-overview.png)

CCC / 2014B had the highest withdrawal rate (46.38%, or 898 of 1,936 registrations).
CCC / 2014J had more withdrawals (1,077), but its larger enrollment of 2,498 brought its rate to 43.11%.

[View the SQL for this report page](sql/analytics/course_withdrawal_rates.sql)


## First-week activity and later withdrawal

Among 28,862 eligible course registrations, 31.67% of registrations with zero
recorded first-week clicks later withdrew, compared with 20.82% of those with
at least one click. The difference was 10.85 percentage points.

| Recorded clicks during days 0–6 | Eligible registrations | Later withdrawals | Withdrawal rate |
|---|---:|---:|---:|
| Zero clicks | 5,658 | 1,792 | 31.67% |
| At least one click | 23,204 | 4,832 | 20.82% |

The comparison includes students registered by course day 0 who were still
enrolled after day 6. Each registration represents one student in one course
offering. Withdrawals with an unknown date were excluded because their timing
could not be established.

Zero clicks identified a group with a higher withdrawal rate. An outreach rule
based on zero clicks alone would have flagged only 1,792 of the 6,624 later
withdrawals (27.1%). Most later withdrawals occurred among students who had
already clicked at least once.

[View the Snowflake SQL](sql/analytics/first_week_activity_withdrawal.sql)

![Later withdrawal rates for registrations with zero clicks and at least one click in the first week, across 22 course offerings](reports/first-week-activity.png)

In 20 of 22 course offerings, registrations with zero first-week clicks had a higher later withdrawal rate. The largest gap was in FFF / 2014J, where 53.70% of the zero-click group later withdrew, compared with 24.29% of those with at least one click.

[Download the Power BI report](reports/Student%20Analytics.pbix) · [View the offering-level SQL](sql/analytics/first_week_activity_withdrawal_by_offering.sql)


## Academic performance

The average recorded assessment score was **75.80 out of 100** across
**173,739 scored results**. Each recorded score contributes equally.
Of the 173,912 student assessment results, 173 had a missing score and
were excluded from the average.

![Academic Performance report showing average scores and scored result counts by course offering and assessment type](reports/academic-performance.png)

For example, in AAA / 2013J, tutor-marked assessments averaged **69.43**
across **1,631 scored results**. The exam for that offering had no
recorded results, so its average is shown as blank.

[View the Snowflake SQL](sql/analytics/create_assessment_performance_view.sql)
