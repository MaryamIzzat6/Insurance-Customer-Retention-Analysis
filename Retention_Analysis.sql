-- Select the team project database before running these queries.

-- 1. Closed claims and declined renewals
SELECT DISTINCT
    CONCAT(c.FirstName, ' ', c.LastName) AS "Customer Name",
    c.PreferredContactChannel AS "Contact Channel",
    c.Retention_score AS "Retention Score",
    cl.ClaimType AS "Claim Type",
    cl.ResolutionTimeDays AS "Days to Resolve",
    CASE WHEN r.AcceptedRenewal = 0 THEN 'No'
    WHEN r.AcceptedRenewal = 1 THEN 'Yes'
    END AS "Renewed"
FROM CUSTOMER c
INNER JOIN POLICY p ON p.ClientID = c.ClientID
INNER JOIN CLAIM cl ON cl.PolicyID = p.PolicyID
INNER JOIN RENEWAL_METRICS r ON r.PolicyID = p.PolicyID
WHERE cl.ClaimStatus = 'Closed'
    AND r.AcceptedRenewal = 0
ORDER BY c.Retention_score ASC;

-- 2. Average customer feedback by policy agent
SELECT
    CONCAT(a.FirstName, ' ', a.LastName) AS "Agent Name",
    a.Office AS "Office",
    a.AvgResponseTimeHours AS "Response Time (Hours)",
    ROUND(AVG(ai.CustomerFeedbackScore), 2) AS "Avg Feedback Score"
FROM AGENT a
INNER JOIN POLICY p ON p.AgentID = a.AgentID
INNER JOIN AGENT_INTERACTION ai ON ai.PolicyID = p.PolicyID
GROUP BY a.AgentID, a.FirstName, a.LastName, a.AvgResponseTimeHours, a.Office
ORDER BY AVG(ai.CustomerFeedbackScore) ASC;

-- 3. Renewal decisions for above-average premium changes
SELECT
    CONCAT(c.FirstName, ' ', c.LastName) AS "Customer Name",
    c.PreferredContactChannel AS "Contact Channel",
    r.PriorPremium AS "Prior Premium",
    r.NewPremium AS "New Premium",
    r.PremiumChangePct AS "Premium Change %",
    CASE WHEN r.AcceptedRenewal = 0 THEN 'No'
    WHEN r.AcceptedRenewal = 1 THEN 'Yes'
    END AS "Renewed",
    p.PolicyType AS "Policy Type",
    p.CoverageLimit AS "Coverage Limit"
FROM CUSTOMER c
INNER JOIN POLICY p ON p.ClientID = c.ClientID
INNER JOIN RENEWAL_METRICS r ON r.PolicyID = p.PolicyID
WHERE r.PremiumChangePct > (
SELECT AVG(PremiumChangePct)
FROM RENEWAL_METRICS
)
ORDER BY r.AcceptedRenewal ASC, r.PremiumChangePct DESC;

-- 4. Retention scores below 50 and follow-up flags
SELECT DISTINCT
    CONCAT(c.FirstName, ' ', c.LastName) AS "Customer Name",
    c.PreferredContactChannel AS "Contact Channel",
    c.Retention_score AS "Retention Score",
    c.Years_with_company AS "Years With Travelers",
    MIN(CONCAT(a.FirstName, ' ', a.LastName)) AS "Assigned Agent"
FROM CUSTOMER c
INNER JOIN POLICY p ON p.ClientID = c.ClientID
INNER JOIN AGENT_INTERACTION ai ON ai.PolicyID = p.PolicyID
INNER JOIN AGENT a ON a.AgentID = p.AgentID
WHERE c.Retention_score < 50
    AND ai.FollowUpRequired = 1
GROUP BY c.ClientID, c.FirstName, c.LastName,
    c.PreferredContactChannel, c.Retention_score, c.Years_with_company
ORDER BY c.Retention_score ASC;
