create DATABASE TelcoChurnAnalysis;
use TelcoChurnAnalysis;
CREATE TABLE Customers (
    customer_id VARCHAR(50) PRIMARY KEY,
    gender VARCHAR(10) NOT NULL,
    senior_citizen INT NOT NULL,
    partner VARCHAR(5) NOT NULL,
    dependents VARCHAR(5) NOT NULL,
    tenure INT NOT NULL
);
CREATE TABLE Services (
    service_id INT PRIMARY KEY,
    customer_id VARCHAR(50) REFERENCES Customers(customer_id),
    phone_service VARCHAR(5) NOT NULL,
    internet_service VARCHAR(20),
    streaming_tv VARCHAR(5),
    streaming_movies VARCHAR(5)
);
CREATE TABLE Contracts_Billing (
    contract_id INT PRIMARY KEY,
    customer_id VARCHAR(50) REFERENCES Customers(customer_id),
    contract_type VARCHAR(20) NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    monthly_charges DECIMAL(10,2) NOT NULL,
    total_charges DECIMAL(10,2)
);
CREATE TABLE Churn (
    customer_id VARCHAR(50) 
        PRIMARY KEY 
        REFERENCES Customers(customer_id),
    churn VARCHAR(5) NOT NULL
);
----------------------------------------------
CREATE TABLE Telco_Staging (
    customerID           VARCHAR(50),
    gender               VARCHAR(20),
    SeniorCitizen        VARCHAR(5),
    Partner              VARCHAR(10),
    Dependents           VARCHAR(10),
    tenure               VARCHAR(10),
    PhoneService         VARCHAR(20),
    MultipleLines        VARCHAR(30),
    InternetService      VARCHAR(30),
    OnlineSecurity       VARCHAR(30),
    OnlineBackup         VARCHAR(30),
    DeviceProtection     VARCHAR(30),
    TechSupport          VARCHAR(30),
    StreamingTV          VARCHAR(30),
    StreamingMovies      VARCHAR(30),
    Contract             VARCHAR(30),
    PaperlessBilling     VARCHAR(10),
    PaymentMethod        VARCHAR(50),
    MonthlyCharges       VARCHAR(20),
    TotalCharges         VARCHAR(20),
    Churn                VARCHAR(10)
);




------------

BULK INSERT Telco_Staging
FROM 'C:\SQLData\Telco-Customer-Churn.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    TABLOCK
);
SELECT TOP 10 * FROM Telco_Staging;
