-- ============================================================
-- Credit Union Member Analytics - Schema & Seed Data
-- Author: Divyesh Challa
-- Tool: SQLite (DB Browser for SQLite)
-- ============================================================

-- Drop tables if re-running
DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS accounts;
DROP TABLE IF EXISTS members;
DROP TABLE IF EXISTS branches;

-- ============================================================
-- BRANCHES
-- ============================================================
CREATE TABLE branches (
    branch_id   INTEGER PRIMARY KEY,
    branch_name TEXT NOT NULL,
    city        TEXT NOT NULL,
    province    TEXT NOT NULL
);

INSERT INTO branches VALUES
(1, 'Downtown Vancouver', 'Vancouver', 'BC'),
(2, 'Burnaby Central',    'Burnaby',   'BC'),
(3, 'Surrey Main',        'Surrey',    'BC'),
(4, 'Richmond North',     'Richmond',  'BC'),
(5, 'North Vancouver',    'North Vancouver', 'BC');

-- ============================================================
-- MEMBERS
-- ============================================================
CREATE TABLE members (
    member_id       INTEGER PRIMARY KEY,
    first_name      TEXT NOT NULL,
    last_name       TEXT NOT NULL,
    email           TEXT,
    join_date       TEXT NOT NULL,   -- ISO date YYYY-MM-DD
    branch_id       INTEGER,
    member_type     TEXT CHECK(member_type IN ('Personal','Business')),
    FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
);

INSERT INTO members VALUES
(1001, 'Aisha',   'Nguyen',     'a.nguyen@email.com',    '2018-03-15', 1, 'Personal'),
(1002, 'Carlos',  'Reyes',      'c.reyes@email.com',     '2019-07-22', 2, 'Personal'),
(1003, 'Priya',   'Sharma',     'p.sharma@biz.com',      '2020-01-10', 1, 'Business'),
(1004, 'Jordan',  'MacLeod',    'j.macleod@email.com',   '2021-05-03', 3, 'Personal'),
(1005, 'Lin',     'Chen',       'l.chen@email.com',      '2017-11-30', 4, 'Personal'),
(1006, 'Omar',    'Hassan',     'o.hassan@biz.com',      '2022-08-19', 5, 'Business'),
(1007, 'Sophie',  'Tremblay',   's.tremblay@email.com',  '2016-04-27', 2, 'Personal'),
(1008, 'Dev',     'Patel',      'd.patel@email.com',     '2025-02-14', 1, 'Personal'),
(1009, 'Fatima',  'Al-Amin',    'f.alamin@biz.com',      '2020-09-05', 3, 'Business'),
(1010, 'Marcus',  'Williams',   'm.williams@email.com',  '2015-06-18', 4, 'Personal'),
(1011, 'Yuki',    'Tanaka',     'y.tanaka@email.com',    '2019-12-01', 5, 'Personal'),
(1012, 'Chloe',   'Dubois',     'c.dubois@email.com',    '2024-10-08', 2, 'Personal'),
(1013, 'Tariq',   'Mahmoud',    't.mahmoud@biz.com',     '2021-03-22', 1, 'Business'),
(1014, 'Elena',   'Kowalski',   'e.kowalski@email.com',  '2018-08-11', 3, 'Personal'),
(1015, 'Ben',     'Foster',     'b.foster@email.com',    '2025-01-20', 5, 'Personal');

-- ============================================================
-- ACCOUNTS
-- ============================================================
CREATE TABLE accounts (
    account_id      INTEGER PRIMARY KEY,
    member_id       INTEGER NOT NULL,
    account_type    TEXT CHECK(account_type IN ('Chequing','Savings','TFSA','RRSP','Business Chequing')),
    open_date       TEXT NOT NULL,
    balance         REAL NOT NULL DEFAULT 0.0,
    is_active       INTEGER NOT NULL DEFAULT 1,  -- 1=active, 0=inactive
    FOREIGN KEY (member_id) REFERENCES members(member_id)
);

INSERT INTO accounts VALUES
(2001, 1001, 'Chequing',         '2018-03-15',  4250.75,  1),
(2002, 1001, 'TFSA',             '2018-06-01',  18500.00, 1),
(2003, 1002, 'Chequing',         '2019-07-22',  1120.40,  1),
(2004, 1002, 'Savings',          '2019-07-22',  3300.00,  1),
(2005, 1003, 'Business Chequing','2020-01-10',  52000.00, 1),
(2006, 1004, 'Chequing',         '2021-05-03',  890.20,   1),
(2007, 1004, 'RRSP',             '2022-01-15',  7800.00,  1),
(2008, 1005, 'Chequing',         '2017-11-30',  310.00,   0),  -- inactive
(2009, 1005, 'TFSA',             '2018-03-10',  25000.00, 1),
(2010, 1006, 'Business Chequing','2022-08-19',  88000.00, 1),
(2011, 1007, 'Chequing',         '2016-04-27',  2100.60,  1),
(2012, 1007, 'RRSP',             '2017-01-10',  34000.00, 1),
(2013, 1008, 'Chequing',         '2023-02-14',  560.00,   1),
(2014, 1009, 'Business Chequing','2020-09-05',  120000.00,1),
(2015, 1010, 'Chequing',         '2015-06-18',  5500.00,  1),
(2016, 1010, 'TFSA',             '2016-01-01',  41000.00, 1),
(2017, 1010, 'RRSP',             '2016-01-01',  67000.00, 1),
(2018, 1011, 'Chequing',         '2019-12-01',  1750.25,  1),
(2019, 1011, 'Savings',          '2020-05-15',  4800.00,  1),
(2020, 1012, 'Chequing',         '2023-10-08',  230.00,   1),
(2021, 1013, 'Business Chequing','2021-03-22',  73500.00, 1),
(2022, 1014, 'Chequing',         '2018-08-11',  3100.00,  1),
(2023, 1014, 'Savings',          '2019-02-01',  9200.00,  1),
(2024, 1015, 'Chequing',         '2024-01-20',  150.00,   1);

-- ============================================================
-- TRANSACTIONS
-- ============================================================
CREATE TABLE transactions (
    txn_id          INTEGER PRIMARY KEY,
    account_id      INTEGER NOT NULL,
    txn_date        TEXT NOT NULL,
    txn_type        TEXT CHECK(txn_type IN ('Deposit','Withdrawal','Transfer','Bill Payment','E-Transfer')),
    amount          REAL NOT NULL,
    description     TEXT,
    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);

INSERT INTO transactions VALUES
-- Member 1001 (Aisha) - Chequing
(1, 2001, '2024-01-05', 'Deposit',      2500.00, 'Payroll deposit'),
(2, 2001, '2024-01-12', 'Bill Payment',  145.00, 'BC Hydro'),
(3, 2001, '2024-01-18', 'Withdrawal',    200.00, 'ATM withdrawal'),
(4, 2001, '2024-02-05', 'Deposit',      2500.00, 'Payroll deposit'),
(5, 2001, '2024-02-14', 'E-Transfer',    300.00, 'Rent contribution'),
(6, 2001, '2024-03-05', 'Deposit',      2500.00, 'Payroll deposit'),
(7, 2001, '2024-03-20', 'Bill Payment',  210.00, 'TELUS Mobile'),
-- Member 1002 (Carlos) - Chequing
(8,  2003, '2024-01-03', 'Deposit',     1800.00, 'Payroll deposit'),
(9,  2003, '2024-01-15', 'Withdrawal',   100.00, 'ATM withdrawal'),
(10, 2003, '2024-02-03', 'Deposit',     1800.00, 'Payroll deposit'),
(11, 2003, '2024-02-20', 'Bill Payment', 89.00,  'Shaw Internet'),
(12, 2003, '2024-03-03', 'Deposit',     1800.00, 'Payroll deposit'),
-- Member 1003 (Priya) - Business
(13, 2005, '2024-01-10', 'Deposit',    15000.00, 'Client invoice #1041'),
(14, 2005, '2024-01-25', 'Withdrawal',  3200.00, 'Supplier payment'),
(15, 2005, '2024-02-10', 'Deposit',    18000.00, 'Client invoice #1042'),
(16, 2005, '2024-02-28', 'Withdrawal',  4100.00, 'Payroll run'),
(17, 2005, '2024-03-10', 'Deposit',    12000.00, 'Client invoice #1043'),
-- Member 1004 (Jordan)
(18, 2006, '2024-01-08', 'Deposit',     2200.00, 'Payroll deposit'),
(19, 2006, '2024-01-22', 'Bill Payment', 120.00, 'Fortis BC'),
(20, 2006, '2024-02-08', 'Deposit',     2200.00, 'Payroll deposit'),
(21, 2006, '2024-03-08', 'Deposit',     2200.00, 'Payroll deposit'),
-- Member 1006 (Omar) - Business (large volume)
(22, 2010, '2024-01-07', 'Deposit',    30000.00, 'Quarterly revenue'),
(23, 2010, '2024-01-20', 'Withdrawal', 12000.00, 'Lease payment'),
(24, 2010, '2024-02-07', 'Deposit',    28000.00, 'Quarterly revenue'),
(25, 2010, '2024-02-22', 'Withdrawal',  8500.00, 'Equipment purchase'),
(26, 2010, '2024-03-07', 'Deposit',    35000.00, 'Quarterly revenue'),
-- Member 1007 (Sophie)
(27, 2011, '2024-01-10', 'Deposit',     3000.00, 'Payroll deposit'),
(28, 2011, '2024-01-28', 'E-Transfer',   500.00, 'Family transfer'),
(29, 2011, '2024-02-10', 'Deposit',     3000.00, 'Payroll deposit'),
(30, 2011, '2024-03-10', 'Deposit',     3000.00, 'Payroll deposit'),
-- Member 1009 (Fatima) - Business
(31, 2014, '2024-01-15', 'Deposit',    40000.00, 'Revenue Q4 settlement'),
(32, 2014, '2024-02-01', 'Withdrawal', 15000.00, 'Inventory purchase'),
(33, 2014, '2024-02-15', 'Deposit',    38000.00, 'Client payment'),
(34, 2014, '2024-03-15', 'Deposit',    42000.00, 'Client payment'),
-- Member 1010 (Marcus) - long-tenured
(35, 2015, '2024-01-04', 'Deposit',     4500.00, 'Payroll deposit'),
(36, 2015, '2024-01-19', 'Bill Payment', 250.00, 'Property tax installment'),
(37, 2015, '2024-02-04', 'Deposit',     4500.00, 'Payroll deposit'),
(38, 2015, '2024-03-04', 'Deposit',     4500.00, 'Payroll deposit'),
-- Member 1012 (Chloe) - new, low activity
(39, 2020, '2024-01-20', 'Deposit',      500.00, 'Initial deposit'),
(40, 2020, '2024-02-20', 'Deposit',      200.00, 'Deposit'),
-- Member 1013 (Tariq) - Business
(41, 2021, '2024-01-12', 'Deposit',    20000.00, 'Invoice payment'),
(42, 2021, '2024-02-12', 'Deposit',    18500.00, 'Invoice payment'),
(43, 2021, '2024-02-25', 'Withdrawal',  6000.00, 'Operating expenses'),
(44, 2021, '2024-03-12', 'Deposit',    22000.00, 'Invoice payment'),
-- Member 1014 (Elena)
(45, 2022, '2024-01-06', 'Deposit',     2800.00, 'Payroll deposit'),
(46, 2022, '2024-02-06', 'Deposit',     2800.00, 'Payroll deposit'),
(47, 2022, '2024-02-18', 'E-Transfer',   150.00, 'Utility split'),
(48, 2022, '2024-03-06', 'Deposit',     2800.00, 'Payroll deposit'),
-- Member 1015 (Ben) - very new, minimal
(49, 2024, '2024-01-20', 'Deposit',      150.00, 'Opening deposit'),
-- Member 1005 (Lin) inactive chequing - no new transactions, showing dormancy
-- Member 1008 (Dev) - minimal
(50, 2013, '2024-01-15', 'Deposit',      600.00, 'Deposit'),
(51, 2013, '2024-02-15', 'Deposit',      600.00, 'Deposit');
