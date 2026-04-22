CREATE DATABASE IF NOT EXISTS shopeepay_mini;
USE shopeepay_mini;

CREATE TABLE Wallets (
    WalletID INT PRIMARY KEY AUTO_INCREMENT,
    UserID INT NOT NULL UNIQUE,
    Balance DECIMAL(15, 0) DEFAULT 0,
    CONSTRAINT CHK_Balance_Positive CHECK (Balance >= 0)
);

CREATE TABLE Transactions (
    TransactionID INT PRIMARY KEY AUTO_INCREMENT,
    WalletID INT NOT NULL,
    TransactionType VARCHAR(20) NOT NULL,
    Amount DECIMAL(15, 0) NOT NULL,
    TransactionDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    Status VARCHAR(20) DEFAULT 'Pending',
    FOREIGN KEY (WalletID) REFERENCES Wallets(WalletID),
    CONSTRAINT CHK_Amount_Valid CHECK (Amount > 0)
);