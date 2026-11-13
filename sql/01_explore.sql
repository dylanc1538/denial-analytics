-- Most common denial reasons overall
SELECT denial_reason, COUNT(*) AS denials
FROM denials
GROUP BY denial_reason
ORDER BY denials DESC;

-- Denial reasons by payer, with dollars at risk
SELECT payer, denial_reason, COUNT(*) AS denials, SUM(billed_amount) AS dollars_at_risk
FROM denials
GROUP BY payer, denial_reason
ORDER BY payer, denials DESC;

-- Total dollars at risk by payer
SELECT payer, SUM(billed_amount) AS dollars_at_risk
FROM denials
GROUP BY payer
ORDER BY dollars_at_risk DESC;