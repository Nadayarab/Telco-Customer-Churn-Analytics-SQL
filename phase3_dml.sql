 CREATE TABLE Payment_Methods ( payment_id INT IDENTITY(1,1) PRIMARY KEY, payment_method VARCHAR(50) NOT NULL UNIQUE );
 ALTER TABLE Telco_Staging ADD last_update DATE;
 -- DROP TABLE Telco_Staging;
 -- Dangerous because it deletes all data permanently
 ----------------------------------------------------
 INSERT INTO Payment_Methods (payment_method)
VALUES('Electronic check'),('Mailed check'),('Bank transfer (automatic)'),('Credit card (automatic)');
UPDATE Telco_Staging SET TotalCharges = '0' WHERE TotalCharges IS NULL OR TotalCharges = '';
DELETE FROM Telco_Staging
WHERE customerID = 'TE';
--DELETE removes selected rows using a WHERE clause and can be rolled back, making it safer for production environments.
TRUNCATE removes all rows from a table instantly, does not support WHERE conditions, and cannot be rolled back.
Therefore, TRUNCATE is not used on production tables because it can cause irreversible data loss if EXCUTED by mestake.
-----------------------------------------------------
