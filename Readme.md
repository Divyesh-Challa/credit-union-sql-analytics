# Credit Union Member Analytics — SQL Project

**Author:** Divyesh Challa  
**Tool:** SQLite (DB Browser for SQLite — free download at sqlitebrowser.org)  
**Dataset:** Fictional dataset modelling a Canadian credit union — members, accounts, and transactions

---

## Project Overview

This project explores a fictional Canadian credit union dataset to answer operational and member-engagement questions that a financial analytics team might tackle day-to-day. The goal was to practice translating real business questions into SQL queries — moving beyond simple lookups toward joins, aggregations, subqueries, and window functions.

---

## Database Schema

| Table          | Description                                              |
|----------------|----------------------------------------------------------|
| `branches`     | 5 fictional BC branches (name, city, province)          |
| `members`      | 15 members with join date, type (Personal/Business), and branch |
| `accounts`     | 24 accounts across Chequing, Savings, TFSA, RRSP, Business Chequing |
| `transactions` | 51 transactions in Q1 2024 (deposits, withdrawals, bill payments, e-transfers) |

---

## Analysis Questions & Key Findings

### Q1 — Branch Member Composition
**Question:** How many members does each branch serve, and what is the Personal vs. Business split?  
**Finding:** Downtown Vancouver has the most members (4) and the highest proportion of Business accounts — useful for allocating business banking staff.

### Q2 — Deposits by Account Type
**Question:** Where are member deposits concentrated across account types?  
**Finding:** Business Chequing accounts hold the largest total balance despite being fewer in number, reflecting the higher transaction volumes of business members.

### Q3 — Multi-Product Members
**Question:** Which members hold more than one account type?  
**Finding:** Long-tenured members (2015–2019 joiners) are significantly more likely to hold 2–3 products, confirming that member tenure correlates with product depth.

### Q4 — Monthly Deposit Trend (Q1 2024)
**Question:** Is deposit volume growing, stable, or declining month-over-month?  
**Finding:** Total deposits increased from January to March, driven largely by business account activity.

### Q5 — Transaction Type Breakdown
**Question:** Which transaction types are most frequent, and what share of volume does each represent?  
**Finding:** Deposits account for the largest share of both transaction count and dollar volume; Bill Payments are the most frequent non-deposit transaction type.

### Q6 — Dormant Account Detection
**Question:** Which active accounts have had zero transactions in 2024?  
**Finding:** Several accounts — including one with a meaningful balance — show no 2024 activity, flagging them for member outreach or compliance review.

### Q7 — Top 5 Members by Deposit Volume
**Question:** Who are the highest-value depositors in Q1 2024, and which branches are they in?  
**Finding:** The top 5 are all Business members, confirming business accounts drive disproportionate deposit volume relative to their count.

### Q8 — Recently Joined Members with Low Balances
**Question:** Which members joined in the last two years but maintain a chequing balance below $500?  
**Finding:** Three recently-joined members have very low balances — these represent engagement opportunities before they become dormant.

---

## SQL Concepts Demonstrated

- `SELECT`, `WHERE`, `ORDER BY`, `LIMIT`
- `JOIN` across multiple tables (INNER, LEFT)
- Aggregations: `COUNT`, `SUM`, `AVG`, `ROUND`
- `GROUP BY` and `HAVING`
- `CASE WHEN` for conditional aggregation
- Subqueries (`NOT IN` subquery for dormant detection)
- Window functions (`SUM() OVER()` for percentage share)
- Date functions: `strftime`, `date('now', '-2 years')`
- String concatenation and `GROUP_CONCAT`

---

## How to Run

1. Download **DB Browser for SQLite**: https://sqlitebrowser.org/dl/
2. Open the app → click **"New Database"** → save as `credit_union.db`
3. Go to **"Execute SQL"** tab
4. Paste and run `schema_and_data.sql` first (creates tables and inserts data)
5. Then run any query from `analysis_queries.sql` one block at a time
