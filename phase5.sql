
SELECT t1.customerID,t1.Contract,t1.MonthlyCharges
FROM Telco_Staging t1
INNER JOIN Telco_Staging t2 ON t1.customerID = t2.customerID;

SELECT t.customerID, t.InternetService
FROM Telco_Staging t
LEFT JOIN Payment_Methods p ON t.PaymentMethod = p.payment_method;

SELECT p.payment_method, t.customerID, t.gender
FROM Telco_Staging t
RIGHT JOIN Payment_Methods p  ON t.PaymentMethod = p.payment_method;

SELECT t.customerID,t.PaymentMethod,p.payment_method
FROM Telco_Staging t
FULL OUTER JOIN Payment_Methods p ON t.PaymentMethod = p.payment_method
WHERE t.customerID IS NULL OR p.payment_method IS NULL;

SELECT t1.customerID AS customer_1,t2.customerID AS customer_2,t1.tenure
FROM Telco_Staging t1 
JOIN Telco_Staging t2 ON t1.tenure = t2.tenure AND t1.customerID <> t2.customerID;
