
SELECT customerID, UPPER(InternetService) AS internet_service,  LOWER(Contract) AS contract_type
FROM Telco_Staging;

Select customerID, tenure, churn,
CASE
     WHEN tenure < 12 AND churn = 'Yes' THEN 'High Risk'
      ELSE 'Low/Medium'
 END AS customer_risk_level
FROM Telco_Staging;


SELECT customerID, CAST(CAST(TotalCharges AS DECIMAL(10,2)) AS INT) AS total_charges_int
FROM Telco_Staging;