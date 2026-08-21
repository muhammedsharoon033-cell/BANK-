CREATE DATABASE IF NOT EXISTS bankdb;
USE bankdb;
CREATE TABLE DimBranch (
BranchKey INT PRIMARY KEY,
BranchCode VARCHAR(20),
BranchName VARCHAR(100),
City VARCHAR(50),
State VARCHAR(50),
Region VARCHAR(20),
BranchType VARCHAR(30),
OpenDate date
);
SELECT COUNT(*) FROM DimBranch;
drop table dimbranch;
TRUNCATE TABLE DimBranch;
SELECT * FROM DimBranch;

CREATE TABLE DimAccount (
    AccountKey INT PRIMARY KEY,
    AccountNumber VARCHAR(30),
    CustomerKey INT,
    BranchKey INT,
    AccountType VARCHAR(20),
    AccountStatus VARCHAR(20),
    OpenDate DATE,
    InterestRate DECIMAL(5,2),
    CurrencyCode VARCHAR(10),
    NomineeRegistered CHAR(1),
    InternetBankingEnabled CHAR(1),
    MobileBankingEnabled CHAR(1));
    
SELECT * FROM DimAccount;
SELECT COUNT(*) FROM DimAccount;
show tables;

USE bankdb;

DROP TABLE IF EXISTS DimEmployee;

CREATE TABLE DimEmployee (
    EmployeeKey INT PRIMARY KEY,
    EmployeeID VARCHAR(20),
    EmployeeName VARCHAR(100),
    Email VARCHAR(100),
    Role VARCHAR(50),
    BranchKey INT,
    Region VARCHAR(20),
    State VARCHAR(50),
    JoiningDate DATE,
    IsActive CHAR(1)
);
USE bankdb;

DROP TABLE IF EXISTS DimLoan;

CREATE TABLE DimLoan (
    LoanKey INT PRIMARY KEY,
    LoanID VARCHAR(30),
    CustomerKey INT,
    LoanProductKey INT,
    BranchKey INT,
    DisbursementDate DATE,
    OriginalLoanAmount DECIMAL(14,2),
    TenureMonths INT,
    CreditScore INT,
    CollateralValue DECIMAL(14,2));
    
DROP TABLE IF EXISTS DimLoanProduct;

CREATE TABLE DimLoanProduct (
    LoanProductKey INT PRIMARY KEY,
    LoanType VARCHAR(30),
    SecuredFlag CHAR(10),
    InterestType VARCHAR(20),
    TenureMonths INT,
    BaseInterestRate DECIMAL(5,2)
);

    
    DROP TABLE IF EXISTS FactAccountBalanceMonthly;

CREATE TABLE FactAccountBalanceMonthly (
    BalanceSnapshotID BIGINT PRIMARY KEY,
    BalanceMonthEndDate DATE,
    AccountKey INT,
    OpeningBalance DECIMAL(14,2),
    TotalCredits DECIMAL(14,2),
    TotalDebits DECIMAL(14,2),
    ClosingBalance DECIMAL(14,2),
    InterestAccrued DECIMAL(14,2),
    MinimumBalanceBreach CHAR(1));
    
select count(*) from FactAccountBalanceMonthly;

DROP TABLE IF EXISTS DimCard;

CREATE TABLE DimCard (
    CardKey INT PRIMARY KEY,
    AccountKey INT,
    CustomerKey INT,
    CardType VARCHAR(20),
    CardVariant VARCHAR(30),
    Network VARCHAR(20),
    IssueDate DATE,
    ExpiryDate DATE,
    CreditLimit DECIMAL(14,2));
    
show tables;

USE bankdb;

DROP TABLE IF EXISTS FactCardTransaction;

CREATE TABLE FactCardTransaction (
    CardTxnID VARCHAR(19) PRIMARY KEY,
    CardKey INT,
    TransactionDateTime DATETIME,
    MerchantName VARCHAR(100),
    MerchantCategory VARCHAR(50),
    Amount DECIMAL(14,2),
    DomesticInternational VARCHAR(20),
    EMIConverted CHAR(1),
    RewardPointsEarned INT
);

select count(*) from FactCardTransaction;

USE bankdb;

DROP TABLE IF EXISTS FactCustomerFeedback;

CREATE TABLE FactCustomerFeedback (
    FeedbackID VARCHAR(20) PRIMARY KEY,
    FeedbackDate DATE,
    CustomerKey INT,
    Channel VARCHAR(50),
    Rating TINYINT,
IssueCategory VARCHAR(50),
    ResolutionDays INT,
    NPSCategory VARCHAR(20)
);

select count(*) from FactCustomerFeedback;

USE bankdb;

DROP TABLE IF EXISTS FactDigitalUsage;

CREATE TABLE FactDigitalUsage (
    UsageID BIGINT PRIMARY KEY,
    UsageDate DATE,
    CustomerKey INT,
    AppLogins INT,
    InternetLogins INT,
    UPITransactions INT,
    BillPayments INT,
    FundTransfers INT,
    SessionDurationMinutes INT
);

USE bankdb;

DROP TABLE IF EXISTS FactFraudAlert;

CREATE TABLE FactFraudAlert (
    AlertID VARCHAR(20) PRIMARY KEY,
    AlertDate DATE,
    CustomerKey INT,
    AlertType VARCHAR(100),
    RiskScore INT,
    AlertStatus VARCHAR(30),
    FraudConfirmed CHAR(1)
);
USE bankdb;

DROP TABLE IF EXISTS FactLoan;

CREATE TABLE FactLoan (
    LoanFactID VARCHAR(20) PRIMARY KEY,
    LoanKey INT,
    SnapshotDate DATE,
    LoanAmount DECIMAL(14,2),
    InterestRate DECIMAL(5,2),
    EMIAmount DECIMAL(14,2),
    OutstandingPrincipal DECIMAL(14,2),
    LoanStatus VARCHAR(20),
    DaysPastDue INT,
    NPAFlag CHAR(1)
);

USE bankdb;

DROP TABLE IF EXISTS FactLoanPayment;

CREATE TABLE FactLoanPayment (
    PaymentID VARCHAR(30) PRIMARY KEY,
    LoanKey INT,
    PaymentDate DATE,
    EMIDueDate DATE,
    EMIAmount DECIMAL(14,2),
    PrincipalPaid DECIMAL(14,2),
    InterestPaid DECIMAL(14,2),
    PenaltyAmount DECIMAL(14,2),
    PaymentStatus VARCHAR(20)

);
USE bankdb;

DROP TABLE IF EXISTS FactTransaction;

CREATE TABLE FactTransaction (
    TransactionID VARCHAR(30) PRIMARY KEY,
    AccountKey INT,
    TransactionDateTime DATETIME,
    TransactionType VARCHAR(20),
    Channel VARCHAR(30),
    Amount DECIMAL(14,2),
    MerchantCategory VARCHAR(50),
    TransactionStatus VARCHAR(20),
    BalanceAfterTxn DECIMAL(14,2),
    LocationCity VARCHAR(50)
);

select count(*) from factTransaction;

ALTER TABLE DimAccount ADD CONSTRAINT fk_account_branch FOREIGN KEY (BranchKey) REFERENCES DimBranch(BranchKey);
ALTER TABLE DimEmployee ADD CONSTRAINT fk_employee_branch FOREIGN KEY (BranchKey) REFERENCES DimBranch(BranchKey);
ALTER TABLE DimCard ADD CONSTRAINT fk_card_account FOREIGN KEY (AccountKey) REFERENCES DimAccount(AccountKey);
ALTER TABLE FactTransaction ADD CONSTRAINT fk_transaction_account FOREIGN KEY (AccountKey) REFERENCES DimAccount(AccountKey);
ALTER TABLE DimLoan ADD CONSTRAINT fk_loan_product FOREIGN KEY (LoanProductKey) REFERENCES DimLoanProduct(LoanProductKey);
ALTER TABLE DimLoan ADD CONSTRAINT fk_loan_branch FOREIGN KEY (BranchKey) REFERENCES DimBranch(BranchKey);
ALTER TABLE FactAccountBalanceMonthly ADD CONSTRAINT fk_balance_account FOREIGN KEY (AccountKey) REFERENCES DimAccount(AccountKey);
ALTER TABLE FactCardTransaction ADD CONSTRAINT fk_cardtxn_card FOREIGN KEY (CardKey) REFERENCES DimCard(CardKey);
ALTER TABLE FactLoan ADD CONSTRAINT fk_factloan_loan FOREIGN KEY (LoanKey) REFERENCES DimLoan(LoanKey);
ALTER TABLE FactLoanPayment ADD CONSTRAINT fk_payment_loan FOREIGN KEY (LoanKey) REFERENCES DimLoan(LoanKey);
ALTER TABLE FactFraudAlert ADD CONSTRAINT fk_alert_customer FOREIGN KEY (CustomerKey) REFERENCES DimCustomer(CustomerKey);
ALTER TABLE FactDigitalUsage ADD CONSTRAINT fk_usage_customer FOREIGN KEY (CustomerKey) REFERENCES DimCustomer(CustomerKey);
ALTER TABLE FactCustomerFeedback ADD CONSTRAINT fk_feedback_customer FOREIGN KEY (CustomerKey) REFERENCES DimCustomer(CustomerKey);
ALTER TABLE DimLoan ADD CONSTRAINT fk_loan_customer FOREIGN KEY (CustomerKey) REFERENCES DimCustomer(CustomerKey);
ALTER TABLE DimCard ADD CONSTRAINT fk_card_customer FOREIGN KEY (CustomerKey) REFERENCES DimCustomer(CustomerKey);
ALTER TABLE DimAccount ADD CONSTRAINT fk_account_customer FOREIGN KEY (CustomerKey) REFERENCES DimCustomer(CustomerKey);

DESCRIBE DimCustomer;
DESCRIBE DimAccount;
DESCRIBE DimCard;
DESCRIBE DimLoan;
DESCRIBE FactCustomerFeedback;
DESCRIBE FactDigitalUsage;
DESCRIBE FactFraudAlert;

USE bankdb;

-- Drop fact tables first
DROP TABLE IF EXISTS FactCardTransaction;
DROP TABLE IF EXISTS FactLoanPayment;
DROP TABLE IF EXISTS FactLoan;
DROP TABLE IF EXISTS FactAccountBalanceMonthly;
DROP TABLE IF EXISTS FactTransaction;
DROP TABLE IF EXISTS FactCustomerFeedback;
DROP TABLE IF EXISTS FactDigitalUsage;
DROP TABLE IF EXISTS FactFraudAlert;

-- Drop dimension tables
DROP TABLE IF EXISTS DimCard;
DROP TABLE IF EXISTS DimLoan;
DROP TABLE IF EXISTS DimAccount;
DROP TABLE IF EXISTS DimEmployee;
DROP TABLE IF EXISTS DimLoanProduct;
DROP TABLE IF EXISTS DimCustomer;
DROP TABLE IF EXISTS DimBranch;
USE bankdb;

DROP TABLE IF EXISTS DimCustomer;



DROP TABLE IF EXISTS DimCustomer;

CREATE TABLE DimCustomer (
    CustomerKey INT PRIMARY KEY,
    CustomerID VARCHAR(20) UNIQUE,
    FullName VARCHAR(100),
    Gender VARCHAR(10),
    DateOfBirth DATE,
    Age INT,
    MaritalStatus VARCHAR(20),
    Occupation VARCHAR(50),
    AnnualIncome DECIMAL(15,2),
    City VARCHAR(50),
    State VARCHAR(50),
    Pincode VARCHAR(10),
    CustomerSegment VARCHAR(30),
    KYCStatus VARCHAR(20),
    RiskCategory VARCHAR(20),
    CustomerSince DATE,
    IsActive CHAR(1)
);
