
--CREATE VIEW vw_customer_overview AS
SELECT customerID, gender, tenure, Contract, InternetService, MonthlyCharges
FROM Telco_Staging;
---------------
--CREATE VIEW vw_churn_summary As
SELECT Contract,
    CASE
        WHEN tenure BETWEEN 0 AND 12 THEN '0-12'
        WHEN tenure BETWEEN 13 AND 24 THEN '13-24'
        ELSE '25+'
    END AS tenure_category,
    MonthlyCharges,
    churn
FROM Telco_Staging;
----------------
-- CREATE VIEW vw_high_risk_customers AS
SELECT
    customerID,
    tenure,
    MonthlyCharges,
    churn
FROM Telco_Staging
WHERE tenure < 12
  AND churn = 'Yes';
-----------------
-- Views are used to store reusable queries for reporting.
-- CTEs are temporary and exist only during query execution.
-- Views simplify reporting by hiding complex SQL logic.
-- Views provide consistent results for multiple users and reports.
-- CTEs are better for step-by-step data transformation.
-- Views are more suitable for dashboards and frequent queries.

