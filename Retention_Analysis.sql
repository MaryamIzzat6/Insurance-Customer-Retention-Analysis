-- Team 10, condo insurance. Select the project database before running.
-- Transcribed from the final presentation, PDF pages 21, 23, 25 and 27.

-- 1. Closed claims and declined renewals on the same policy
SELECT CONCAT(c.FirstName, ' ', c.LastName) AS "Customer Name",
       c.PreferredContactChannel AS "Contact Channel",
       c.Retention_score AS "Retention Score",
       MIN(cl.ClaimType) AS "Claim Type",
       MIN(cl.ResolutionTimeDays) AS "Days to Resolve",
       CASE WHEN MIN(r.AcceptedRenewal) = 0 THEN 'No'
            WHEN MIN(r.AcceptedRenewal) = 1 THEN 'Yes' END AS "Renewed"
FROM CUSTOMER c
INNER JOIN POLICY p ON p.ClientID = c.ClientID
INNER JOIN CLAIM cl ON cl.PolicyID = p.PolicyID
INNER JOIN RENEWAL_METRICS r ON r.PolicyID = p.PolicyID
WHERE cl.ClaimStatus = 'Closed' AND r.AcceptedRenewal = 0
GROUP BY c.ClientID, c.FirstName, c.LastName, c.PreferredContactChannel, c.Retention_score
ORDER BY c.Retention_score ASC;

-- 2. Agent feedback and renewal outcomes. Counts reflect joined rows.
SELECT CONCAT(a.FirstName, ' ', a.LastName) AS "Agent Name",
       a.Office AS "Office",
       a.AvgResponseTimeHours AS "Response Time (Hours)",
       ROUND(AVG(ai.CustomerFeedbackScore), 2) AS "Avg Feedback Score",
       SUM(CASE WHEN r.AcceptedRenewal = 1 THEN 1 ELSE 0 END) AS "Count of Renewals",
       SUM(CASE WHEN r.AcceptedRenewal = 0 THEN 1 ELSE 0 END) AS "Count of Non-Renewals"
FROM AGENT a
INNER JOIN POLICY p ON p.AgentID = a.AgentID
INNER JOIN AGENT_INTERACTION ai ON ai.PolicyID = p.PolicyID
INNER JOIN RENEWAL_METRICS r ON r.PolicyID = p.PolicyID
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

-- 4. Coverage transparency and renewal decisions
SELECT CONCAT(c.FirstName, ' ', c.LastName) AS "Customer Name",
       c.Retention_score AS "Retention Score",
       MIN(ct.InquiryCount) AS "Inquiry Count",
       MIN(ct.UnderstandingScore) AS "Understanding Score",
       MIN(ct.ConfusionFlag) AS "Confusion Flag",
       CASE WHEN MIN(r.AcceptedRenewal) = 0 THEN 'No'
            WHEN MIN(r.AcceptedRenewal) = 1 THEN 'Yes' END AS "Renewed"
FROM CUSTOMER c
INNER JOIN POLICY p ON p.ClientID = c.ClientID
INNER JOIN COVERAGE_TRANSPARENCY ct ON ct.PolicyID = p.PolicyID
INNER JOIN RENEWAL_METRICS r ON r.PolicyID = p.PolicyID
GROUP BY c.ClientID, c.FirstName, c.LastName, c.Retention_score
ORDER BY MIN(ct.InquiryCount) DESC;
