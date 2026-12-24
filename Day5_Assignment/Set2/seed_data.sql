USE bank_accounts;

INSERT INTO branches (branch_name, city) VALUES
('MG Road Branch', 'Bengaluru'),
('Anna Nagar Branch', 'Chennai'),
('Bandra Branch', 'Mumbai'),
('Park Street Branch', 'Kolkata'),
('Connaught Place Branch', 'Delhi');

INSERT INTO relationship_managers (rm_name, rm_email, branch_id) VALUES
('Rohan Sharma', 'rohan.sharma@bank.com', 1),
('Priya Nair', 'priya.nair@bank.com', 2),
('Amit Verma', 'amit.verma@bank.com', 3),
('Sneha Roy', 'sneha.roy@bank.com', 4),
('Karan Mehta', 'karan.mehta@bank.com', 5);

INSERT INTO customers (customer_name, address, phone) VALUES
('Aarav Patel', '12 Indiranagar, Bengaluru', '9000100001'),
('Diya Menon', '45 Anna Nagar, Chennai', '9000100002'),
('Vikram Rao', '88 Bandra West, Mumbai', '9000100003'),
('Ananya Sen', '19 Park Street, Kolkata', '9000100004'),
('Kabir Joshi', '77 Saket, Delhi', '9000100005'),
('Meera Iyer', '23 Koramangala, Bengaluru', '9000100006'),
('Siddharth Das', '56 Velachery, Chennai', '9000100007'),
('Neha Kapoor', '90 Powai, Mumbai', '9000100008');

INSERT INTO accounts (account_number, account_type, branch_id, rm_id, balance, opened_date) VALUES
('ACC1001', 'SAVINGS', 1, 1, 85000.50, '2026-10-15'),
('ACC1002', 'CURRENT', 2, 2, 150000.00, '2026-11-02'),
('ACC1003', 'SALARY', 3, 3, 42000.00, '2026-11-20'),
('ACC1004', 'FD', 4, 4, 250000.75, '2026-10-28'),
('ACC1005', 'SAVINGS', 5, 5, 30000.00, '2026-07-10'),
('ACC1006', 'CURRENT', 1, 1, 95000.25, '2026-12-05'),
('ACC1007', 'SAVINGS', 2, 2, 62000.00, '2026-08-18'),
('ACC1008', 'FD', 3, 3, 180000.00, '2026-12-10');

INSERT INTO account_holders (account_id, customer_id, holder_role) VALUES
(1, 1, 'PRIMARY'),
(1, 6, 'JOINT'),
(2, 2, 'PRIMARY'),
(3, 3, 'PRIMARY'),
(4, 4, 'PRIMARY'),
(5, 5, 'PRIMARY'),
(6, 6, 'PRIMARY'),
(7, 7, 'PRIMARY'),
(8, 8, 'PRIMARY');

SELECT 'branches' AS table_name, COUNT(*) AS row_count FROM branches
UNION ALL
SELECT 'relationship_managers', COUNT(*) FROM relationship_managers
UNION ALL
SELECT 'customers', COUNT(*) FROM customers
UNION ALL
SELECT 'accounts', COUNT(*) FROM accounts
UNION ALL
SELECT 'account_holders', COUNT(*) FROM account_holders;

/*
output
+-----------------------+-----------+
| table_name            | row_count |
+-----------------------+-----------+
| branches              |         5 |
| relationship_managers |         5 |
| customers             |         8 |
| accounts              |         8 |
| account_holders       |         9 |
+-----------------------+-----------+

this file inserts sample branches, managers, customers, accounts, and account holders.
it includes a joint account entry and accounts opened across different months and balances.
the final query prints the row count for each table to verify the loaded data.
*/
