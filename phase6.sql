SELECT customerID, MonthlyCharges
FROM Telco_Staging
WHERE CAST(MonthlyCharges AS DECIMAL(10,2)) >(SELECT AVG(CAST(MonthlyCharges AS DECIMAL(10,2)))
FROM Telco_Staging);

SELECT *
FROM (SELECT TOP 10  customerID, MonthlyCharges,tenure,  InternetService
FROM Telco_Staging
WHERE InternetService = 'Fiber optic'
ORDER BY MonthlyCharges DESC, tenure ASC
) AS HighRiskCustomers;
 
SELECT customerID,MonthlyCharges
FROM Telco_Staging
WHERE CAST(MonthlyCharges AS DECIMAL(10,2)) >(SELECT AVG(CAST(MonthlyCharges AS DECIMAL(10,2)))
FROM Telco_Staging);

WITH CleanData AS (SELECT customerID, CAST(MonthlyCharges AS DECIMAL(10,2)) AS MonthlyCharges,
CAST(TotalCharges AS DECIMAL(10,2)) AS TotalCharges,tenure,InternetService,Contract
FROM Telco_Staging
WHERE MonthlyCharges IS NOT NULL AND TotalCharges IS NOT NULL AND tenure >= 0),
ChurnSegmentation AS (Select    customerID,tenure,
CASE
     WHEN tenure BETWEEN 0 AND 12 THEN '0-12'
     WHEN tenure BETWEEN 13 AND 24 THEN '13-24'
     ELSE '25+'
END AS tenure_group
FROM CleanData)
SELECT *FROM ChurnSegmentation;

-- CTE improves query readability and makes complex logic easier to understand.
-- CTE can be reused multiple times within the same query.
-- CTE simplifies maintenance compared to deeply nested subqueries.
