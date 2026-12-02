-- #1 denial reason for each payer

WITH counts AS (
    SELECT payer, denial_reason, COUNT(*) AS n
    FROM denials
    GROUP BY payer, denial_reason
),
ranked AS (
    SELECT *, ROW_NUMBER() OVER (PARTITION BY payer ORDER BY n DESC) AS rk
    FROM counts
)
SELECT payer, denial_reason, n
FROM ranked 
WHERE rk = 1
ORDER BY n DESC; 

-- Which action wins most often? 
SELECT action_taken,
COUNT(*) AS worked, 
ROUND(AVG(CASE WHEN outcome = 'Paid'
               THEN 1 ELSE 0 END) * 100, 1) AS win_rate_pct
               FROM denials
               WHERE outcome <> 'Open'
               GROUP BY action_taken
               ORDER BY win_rate_pct DESC;
