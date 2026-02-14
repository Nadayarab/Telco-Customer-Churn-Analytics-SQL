SELECT customerID    AS Customer_ID ,gender AS Gender, Contract AS Contract_Type, InternetService AS Internet_Service,
MonthlyCharges    AS Monthly_Charges,churn             AS Churn_Status,
CASE
        WHEN tenure BETWEEN 0 AND 12 THEN '0-12'
        WHEN tenure BETWEEN 13 AND 24 THEN '13-24'
        ELSE '25+'
    END AS Tenure_Category,

    CASE
        WHEN tenure < 12 AND churn = 'Yes' THEN 'High Risk'
        ELSE 'Low/Medium'
    END AS Customer_Risk_Level

FROM Telco_Staging;
