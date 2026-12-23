-- Name: Shiwank Trivedi
-- Roll No: RU 25 11385
-- Unit: 4 | Question: 4.3
-- Practical: Transaction Control

CREATE TABLE Bank_Account (
    account_id INT PRIMARY KEY,
    account_holder VARCHAR(100),
    balance NUMERIC(12,2) CHECK (balance >= 0)
);

INSERT INTO Bank_Account VALUES
(1, 'Aman', 10000),
(2, 'Riya', 5000);

-- Successful transaction: transfer 1000
BEGIN;

UPDATE Bank_Account
SET balance = balance - 1000
WHERE account_id = 1
  AND balance >= 1000;

UPDATE Bank_Account
SET balance = balance + 1000
WHERE account_id = 2;

COMMIT;

SELECT * FROM Bank_Account;

BEGIN;

UPDATE Bank_Account
SET balance = balance - 500
WHERE account_id = 1;

ROLLBACK;

SELECT * FROM Bank_Account;

BEGIN;

SELECT * FROM Bank_Account
WHERE account_id = 1
FOR UPDATE;

COMMIT;

