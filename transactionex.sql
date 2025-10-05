-- Create database
CREATE DATABASE IF NOT EXISTS bank_demo;
USE bank_demo;

-- Drop tables if they exist (for clean start)
DROP TABLE IF EXISTS transaction_log;
DROP TABLE IF EXISTS accounts;

-- Create accounts table
CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    account_holder VARCHAR(50) NOT NULL,
    balance DECIMAL(10, 2) NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create transaction log table
CREATE TABLE transaction_log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    from_account INT,
    to_account INT,
    amount DECIMAL(10, 2),
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20)
);

-- Insert sample data
INSERT INTO accounts (account_id, account_holder, balance) VALUES
(1, 'Alice Johnson', 5000.00),
(2, 'Bob Smith', 3000.00),
(3, 'Charlie Brown', 7000.00),
(4, 'Diana Prince', 2000.00),
(5, 'Eve Wilson', 4500.00);

-- View initial data
SELECT * FROM accounts;

grant all privileges on bank_demo.* to 'neha@localhost';

grant all privileges on bank_demo.* to 'neharika@localhost';
select *from transaction_log;
select *from accounts;

