SELECT COUNT(customerID) AS Total_Customers
FROM Telco_Staging;

SELECT Contract,AVG(TRY_CAST(MonthlyCharges AS FLOAT)) AS Avg_Monthly_Charges
FROM Telco_Staging
GROUP BY Contract;

SELECT Churn, COUNT(customerID) AS Customer_Count
FROM Telco_Staging
GROUP BY Churn;

SELECT TOP 1Contract,COUNT(*) AS Churned_Customers
FROM Telco_Staging
WHERE Churn = 'Yes'
GROUP BY Contract
ORDER BY COUNT(*) DESC;

SELECT PaymentMethod, AVG(TRY_CAST(tenure AS INT)) AS Avg_Tenure
FROM Telco_Staging
GROUP BY PaymentMethod;

SELECT PaymentMethod, COUNT(customerID) AS Customer_Count
FROM Telco_Staging
GROUP BY PaymentMethod
HAVING COUNT(customerID) > 1000;

SELECT
    AVG(ISNULL(TRY_CAST(MonthlyCharges AS FLOAT), 0)) AS Avg_Monthly_Charges
FROM Telco_Staging;


