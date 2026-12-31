# Insurance Customer Retention Analysis

When a condo insurance customer declines a renewal, what can we learn from their premium, claims history, and conversations with their agent?

For a University of Connecticut team project, we built a relational database using simulated insurance records. As the team's data analyst, I wrote four SQL queries and helped interpret the results.

## Project Files

- [SQL Queries](Retention_Analysis.sql) — Four queries covering claims, agent feedback, pricing, and coverage questions.
- [Project Presentation](Insurance_Retention_Presentation.pdf) — ER diagram, database schema, query results, and recommendations.

## What I explored

| Question | How I approached it |
| --- | --- |
| Which customers had a closed claim and a declined renewal on the same policy? | I joined claims and renewal records by policy and grouped the results by customer. |
| How did agent feedback compare with renewal outcomes? | I ranked agents by average feedback and counted renewal and non-renewal records alongside response times. |
| Did everyone facing an above-average premium change decline to renew? | I used a subquery to calculate the average percentage change and kept both decisions in the results. |
| How did customers who asked about coverage respond at renewal? | I compared inquiry counts, understanding scores, and confusion flags with renewal decisions. |

## What stood out

Some customers renewed even when their premium change exceeded the average. That made me curious about what else might matter at renewal, especially whether customers understood their coverage. One recommendation was to flag unresolved coverage questions for an agent to address before renewal.

## Reading the results

The sample had few non-renewals involving closed claims. We could identify cases to review, but could not establish why a customer left.

The SQL follows the presentation. Multiple interactions can count the same renewal more than once in the agent query. The claims and coverage queries take separate minimum values per customer, so those values can come from different records.

The script requires an existing database matching the schema in the presentation. The repository does not include the underlying data.

*University of Connecticut · Team 10 · Condo Insurance Database Project*
