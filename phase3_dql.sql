
-----------------------------------------------------
SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES;


SELECT TABLE_NAME, COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME IN ('Telco_Staging', 'Payment_Methods');


SELECT TABLE_NAME, CONSTRAINT_NAME, CONSTRAINT_TYPE
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS;


SELECT * FROM Telco_Staging
WHERE customerID IS NULL;


SELECT customerID, MonthlyCharges FROM Telco_Staging
WHERE TRY_CAST(MonthlyCharges AS FLOAT) < 0;

SELECT DISTINCT Contract FROM Telco_Staging;

SELECT MonthlyCharges,ISNUMERIC(MonthlyCharges) AS IsNumeric,
TRY_CAST(MonthlyCharges AS FLOAT) AS ConvertedValue
FROM Telco_Staging;

SELECT TOP 20 customerID AS CustomerID, TotalCharges AS TotalFee
FROM Telco_Staging
ORDER BY TRY_CAST(TotalCharges AS FLOAT) DESC;





