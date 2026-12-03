Query 1: overall KPIs

SELECT COUNT(*) AS total_customers,
       SUM(ChurnFlag) AS churned,
       ROUND(100.0 * SUM(ChurnFlag) / COUNT(*), 2) AS churn_rate_pct,
       ROUND(SUM(CASE WHEN ChurnFlag = 1 THEN MonthlyCharges END), 2) AS revenue_at_risk
FROM churn;



Query 2: churn by contract

SELECT Contract,
       COUNT(*) AS customers,
       SUM(ChurnFlag) AS churned,
       ROUND(100.0 * SUM(ChurnFlag) / COUNT(*), 2) AS churn_rate_pct
FROM churn
GROUP BY Contract
ORDER BY churn_rate_pct DESC;



Query 3: CTE, tenure group vs overall

WITH overall AS (
    SELECT 100.0 * SUM(ChurnFlag) / COUNT(*) AS avg_rate FROM churn
),
by_group AS (
    SELECT TenureGroup,
           COUNT(*) AS customers,
           100.0 * SUM(ChurnFlag) / COUNT(*) AS rate
    FROM churn
    GROUP BY TenureGroup
)
SELECT g.TenureGroup,
       g.customers,
       ROUND(g.rate, 2) AS churn_rate_pct,
       ROUND(g.rate - o.avg_rate, 2) AS diff_vs_overall
FROM by_group g, overall o
ORDER BY g.TenureGroup;



Query 4: window function, rank payment methods

SELECT PaymentMethod,
       COUNT(*) AS customers,
       ROUND(100.0 * SUM(ChurnFlag) / COUNT(*), 2) AS churn_rate_pct,
       ROUND(SUM(CASE WHEN ChurnFlag = 1 THEN MonthlyCharges END), 0) AS revenue_at_risk,
       RANK() OVER (ORDER BY 1.0 * SUM(ChurnFlag) / COUNT(*) DESC) AS risk_rank
FROM churn
GROUP BY PaymentMethod;


Query 5: worst segments


SELECT Contract, TenureGroup,
       COUNT(*) AS customers,
       ROUND(100.0 * SUM(ChurnFlag) / COUNT(*), 2) AS churn_rate_pct
FROM churn
GROUP BY Contract, TenureGroup
ORDER BY churn_rate_pct DESC
LIMIT 5;


Query 6: validation check

SELECT
  SUM(CASE WHEN customerID IS NULL THEN 1 ELSE 0 END) AS null_ids,
  SUM(CASE WHEN MonthlyCharges <= 0 THEN 1 ELSE 0 END) AS bad_charges,
  COUNT(*) - COUNT(DISTINCT customerID) AS duplicate_ids
FROM churn;