\# Course withdrawal rate



For each course offering (code\_module and code\_presentation), divide the

number of registrations with final\_result = 'Withdrawn' by the total

number of registrations in that offering.



Count each student once per offering. Use final\_result from studentInfo.csv

to classify the outcome and date\_unregistration from studentRegistration.csv

to measure when a withdrawal occurred.



\## Validation against the source files



\- Overall withdrawal rate: 10,156 withdrawals / 32,593 registrations = 31.16%.

\- Of those withdrawals, 10,063 have a numeric day and 93 have an unknown day (?).

\- Nine registrations have a numeric unregistration day and a final result of Fail.

&#x20; They are included in total registrations and classified as Fail.

