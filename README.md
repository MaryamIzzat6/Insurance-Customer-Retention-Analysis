# Insurance Customer Retention Analysis

When a customer decides not to renew their condo insurance policy, what can we learn from their experience with the company?

As part of a team project at the University of Connecticut, we developed a relational database to explore customer retention in the condo insurance industry.

## Project Overview

Our project examined how claims experiences, premium changes, agent interactions, and customer follow-ups could help an insurance company better understand customer retention.

## My Contribution

As the data analyst on our team, I developed four SQL queries to answer business questions using information across multiple related tables.

My focus was on identifying customers who might benefit from additional outreach and exploring potential areas for improvement in customer service and retention.

## Business Questions

### 1. Claims Experience
Which customers had a closed claim and declined their policy renewal?

I examined claim types, resolution times, and customer retention scores to identify patterns worth investigating.

### 2. Agent Performance
Which agents received the lowest average customer feedback scores?

I calculated average feedback scores by agent and included their office and response time to provide additional context.

### 3. Pricing Sensitivity
How did customers respond to above-average premium changes?

I used a subquery to calculate the average premium change and examined renewal decisions among customers above that threshold.

### 4. Customer Follow-Up
Which customers with low retention scores were flagged for follow-up?

I identified customers with retention scores below 50 whose interactions indicated a need for follow-up, prioritizing those with the lowest scores.

## SQL Techniques

- INNER JOIN across multiple relational tables
- Aggregate functions including AVG() and MIN()
- Subqueries
- CASE statements
- GROUP BY and ORDER BY
- Conditional filtering and DISTINCT

## Business Applications

The analysis provides a starting point for:

- Identifying customers who may be at risk of leaving
- Evaluating agent performance and customer satisfaction
- Investigating the relationship between pricing and renewals
- Prioritizing customer outreach

## Project Files

- [SQL Queries](Retention_Analysis.sql)

## Academic Context

University of Connecticut  
Team 10 | Condo Insurance Database Project

This was a collaborative academic project. My primary responsibility was developing SQL queries and interpreting their business applications.
