-- Finding 1: Which payer has the most denials, and which has the most dollars at risk?
SELECT payer, COUNT(*) AS denials,
ROUND(AVG(billed_amount)) AS avg_billed,
SUM(billed_amount) AS dollars_at_risk
FROM denials
GROUP BY payer
ORDER BY dollars_at_risk DESC; 
-- Finding 2: What share of denied dollars was potentially preventable?
SELECT CASE WHEN denial_reason IN ('Precert / authorization absent',
                'Timely filing limit expired',
                'Missing or invalid claim information',
                'Modifier inconsistent or missing')
                THEN 'Preventable' ELSE 'Other' END AS category,
                COUNT(*) AS denials, 
                SUM(billed_amount) AS dollars, 
                ROUND(100.0 * SUM (billed_amount) / SUM(SUM(billed_amount)) OVER (), 1) AS pct_of_dollars
                FROM denials 
                GROUP BY category
                ORDER BY dollars desc;
--Finding 3: How does recovery vary by denial reason?
SELECT denial_reason,
COUNT(*) AS resolved, 
ROUND(AVG(CASE WHEN outcome = 'Paid'
               THEN 1 ELSE 0 END) * 100, 1) AS win_rate_pct
               FROM denials
               WHERE outcome <> 'Open'
               GROUP BY denial_reason
               ORDER BY win_rate_pct DESC;
