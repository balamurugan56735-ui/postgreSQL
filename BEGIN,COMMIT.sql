CREATE TABLE bank_accounts (
    account_id INT PRIMARY KEY,
    account_name VARCHAR(50),
    balance NUMERIC(10,2)
);
INSERT INTO bank_accounts
VALUES
(1, 'Bala', 10000),
(2, 'Ravi', 5000);
SELECT * FROM bank_accounts;
BEGIN;

UPDATE bank_accounts
SET balance = balance - 2000
WHERE account_id = 1;

UPDATE bank_accounts
SET balance = balance + 2000
WHERE account_id = 2;

COMMIT;
SELECT * FROM bank_accounts;
BEGIN;

UPDATE bank_accounts
SET balance = balance - 1000
WHERE account_id = 1;

UPDATE bank_accounts
SET balance = balance + 1000
WHERE account_id = 2;

ROLLBACK;
SELECT * FROM bank_accounts;