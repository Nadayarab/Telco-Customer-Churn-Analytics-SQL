 CREATE TABLE Payment_Methods ( payment_id INT IDENTITY(1,1) PRIMARY KEY, payment_method VARCHAR(50) NOT NULL UNIQUE );
 ALTER TABLE Telco_Staging ADD last_update DATE;
 -- DROP TABLE Telco_Staging;
 -- Dangerous because it deletes all data permanently
 ----------------------------------------------------

