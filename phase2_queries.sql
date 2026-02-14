CREATE DATABASE TelcoChurnAnalysis;
use TelcoChurnAnalysis;
select customerID AS CustomerID ,tenure from Telco_Staging;--1
SELECT customerID AS CustomerID ,MonthlyCharges  AS MonthlyFee
FROM Telco_Staging
WHERE CAST(MonthlyCharges AS FLOAT) > 100;--2
SELECT customerID ,InternetService,Contract
FROM Telco_Staging
WHERE InternetService = 'Fiber optic' AND Contract = 'Month-to-month';---3
-----------------------------------------
SELECT customerID AS CustomerID  , tenure FROM Telco_Staging
ORDER BY CAST(tenure AS INT) DESC;--1
SELECT TOP 15 customerID ,TotalCharges FROM Telco_Staging
ORDER BY CAST(TotalCharges AS FLOAT) DESC;--2
------------------------------------------
SELECT customerID AS CustomerID,MonthlyCharges AS MonthlyFee, tenure FROM Telco_Staging
WHERE CAST(MonthlyCharges AS FLOAT) > 100
ORDER BY CAST(tenure AS INT) DESC;
