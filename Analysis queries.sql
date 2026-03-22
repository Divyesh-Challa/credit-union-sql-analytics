-- ============================================================
-- Credit Union Member Analytics — Analysis Queries
-- Author: Divyesh Challa
-- Dataset: Fictional CU member/account/transaction data (2024)
-- Tool: SQLite
-- ============================================================
-- QUESTION 1:
-- How many members does each branch serve, and what is the
-- split between Personal and Business members?
-- → Helps branches understand their member composition.
-- ============================================================
SELECT
    b.branch_name,
    b.city,
    COUNT(m.member_id)                                        AS total_members,
    SUM(CASE WHEN m.member_type = 'Personal'  THEN 1 ELSE 0 END) AS personal_members,
    SUM(CASE WHEN m.member_type = 'Business'  THEN 1 ELSE 0 END) AS business_members
FROM branches b
LEFT JOIN members m ON b.branch_id = m.branch_id
GROUP BY b.branch_id, b.branch_name, b.city
ORDER BY total_members DESC;

-- ============================================================
-- QUESTION 2:
-- What is the total balance held across each account type?
-- → Useful for understanding where member deposits are concentrated.
-- ============================================================
SELECT
    account_type,
    COUNT(*)               AS num_accounts,
    ROUND(SUM(balance), 2) AS total_balance,
    ROUND(AVG(balance), 2) AS avg_balance
FROM accounts
WHERE is_active = 1
GROUP BY account_type
ORDER BY total_balance DESC;

-- ============================================================
-- QUESTION 3:
-- Which members hold multiple account types?
-- → Multi-product members are generally more engaged and
--   less likely to leave.
-- ============================================================
SELECT
    m.member_id,
    m.first_name || ' ' || m.last_name AS member_name,
    m.member_type,
    COUNT(a.account_id)                AS num_accounts,
    GROUP_CONCAT(a.account_type, ', ') AS account_types
FROM members m
JOIN accounts a ON m.member_id = a.member_id
WHERE a.is_active = 1
GROUP BY m.member_id
HAVING COUNT(a.account_id) > 1
ORDER BY num_accounts DESC;

-- ============================================================
-- QUESTION 4:
-- What is the monthly deposit volume trend across Q1 2024?
-- → Identifies whether deposit activity is growing, stable,
--   or declining — a key liquidity signal.
-- ============================================================
SELECT
    strftime('%Y-%m', txn_date)  AS month,
    COUNT(*)                     AS num_deposits,
    ROUND(SUM(amount), 2)        AS total_deposited
FROM transactions
WHERE txn_type = 'Deposit'
  AND txn_date BETWEEN '2024-01-01' AND '2024-03-31'
GROUP BY month
ORDER BY month;

-- ============================================================
-- QUESTION 5:
-- Which transaction types are most common, and what share
-- of total volume does each represent?
-- → Helps operations teams anticipate workload and channel usage.
-- ============================================================
SELECT
    txn_type,
    COUNT(*)                                                AS num_transactions,
    ROUND(SUM(amount), 2)                                   AS total_amount,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1)     AS pct_of_txns
FROM transactions
GROUP BY txn_type
ORDER BY num_transactions DESC;

-- ============================================================
-- QUESTION 6:
-- Which accounts have had NO transactions in 2024 (dormant)?
-- → Dormant accounts are a risk and compliance concern for
--   financial institutions.
-- ============================================================
SELECT
    a.account_id,
    m.first_name || ' ' || m.last_name AS member_name,
    a.account_type,
    a.balance,
    a.open_date
FROM accounts a
JOIN members m ON a.member_id = m.member_id
WHERE a.is_active = 1
  AND a.account_id NOT IN (
      SELECT DISTINCT account_id
      FROM transactions
      WHERE txn_date >= '2024-01-01'
  )
ORDER BY a.balance DESC;

-- ============================================================
-- QUESTION 7:
-- Who are the top 5 members by total deposit volume in Q1 2024,
-- and which branch are they associated with?
-- → Identifies high-value members for relationship management.
-- ============================================================
SELECT
    m.first_name || ' ' || m.last_name AS member_name,
    m.member_type,
    b.branch_name,
    ROUND(SUM(t.amount), 2)            AS total_deposits
FROM transactions t
JOIN accounts a  ON t.account_id  = a.account_id
JOIN members  m  ON a.member_id   = m.member_id
JOIN branches b  ON m.branch_id   = b.branch_id
WHERE t.txn_type = 'Deposit'
  AND t.txn_date BETWEEN '2024-01-01' AND '2024-03-31'
GROUP BY m.member_id
ORDER BY total_deposits DESC
LIMIT 5;

-- ============================================================
-- QUESTION 8:
-- Which members joined in the last 2 years but have a balance
-- below $500 in their primary chequing account?
-- → Flags recently-acquired members who may need engagement
--   to deepen their relationship with the credit union.
-- ============================================================
SELECT
    m.member_id,
    m.first_name || ' ' || m.last_name AS member_name,
    m.join_date,
    b.branch_name,
    a.balance                          AS chequing_balance
FROM members m
JOIN accounts  a ON m.member_id  = a.member_id
JOIN branches  b ON m.branch_id  = b.branch_id
WHERE a.account_type = 'Chequing'
  AND a.is_active    = 1
  AND a.balance      < 500
  AND m.join_date    >= date('now', '-2 years')
ORDER BY a.balance ASC;
