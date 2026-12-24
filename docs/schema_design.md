# Schema design – banking-project

> Status: in progress. Done: business questions, grain, `customers` columns.
> Next: `accounts` and `transactions` columns, keys, constraints, ERD, decision journal.

## Business questions

1. Which accounts had an unusually large transaction compared with their normal activity?
2. How much money moved per currency each day?
3. Which customers live in one country but make payments from another?
4. Which customers suddenly started paying in a currency they never used before?
5. Do customers have accounts in both the local currency and a foreign currency?
6. Which accounts had many transactions within a few minutes?
7. Which inactive accounts suddenly became active with large amounts?
8. Which new accounts (opened less than 30 days ago) already have large transactions?
9. How many transactions were declined, and for which reasons?

## Tables and grain

### customers
- Answers questions: 3, 4, 5
- One row = one customer

### accounts
- Answers questions: 1, 5, 6, 7, 8
- One row = one account

### transactions
- Answers questions: 1, 2, 3, 4, 6, 7, 8, 9
- One row = one transaction

`transactions` answers 8 of the 9 questions, so it is the centre of the model
(and the fact table in the mart).

## Columns

### customers – columns

| Column | Type | Why (question number, or "identity") |
|---|---|---|
| customer_id | INT GENERATED ALWAYS AS IDENTITY | identity |
| national_id | TEXT | identity (CNP for Romanian customers; fake values only, masked later) |
| first_name | TEXT | identity |
| last_name | TEXT | identity |
| date_of_birth | DATE | identity |
| email | TEXT | identity / contact |
| phone | TEXT | identity / contact |
| country | CHAR(2) | 3 (ISO code, e.g. `RO`, `DE`) |
| city | TEXT | profile / segmentation |
| customer_type | TEXT | profile / segmentation (individual / business) |
| customer_since | DATE | profile / segmentation |

### accounts – columns
| Column | Type | Why (question number, or "identity") |
|---|---|---|
| account_id | INT GENERATED ALWAYS AS IDENTITY | identity |
| customer_id | INT | 5 |
| account_number | TEXT | identity |
| account_type | TEXT | segmentation |
| currency | CHAR(3) | 2,4,5 |
| opened_on | DATE | 8, segmentation |
| status | TEXT | 7, segmentation |
| balance | NUMERIC(15,2) | displayed to users; checked against transactions by reconciliation |


### transactions – columns
| Column | Type | Why (question number, or "identity") |
|---|---|---|
| transaction_id | BIGINT GENERATED ALWAYS AS IDENTITY | identity |
| account_id | INT | link to the account; questions 1, 6, 7, 8 |
| occurred_at | TIMESTAMPTZ | 6,7,8 |
| amount |  NUMERIC(15,2) | 1,2,7,8 |
| currency | CHAR(3) | 2,4 |
| transaction_type | TEXT | checks the amount's sign; reports by typ  |
| country | CHAR(2) | 3 (ISO code, e.g. `RO`, `DE`) |
| status | TEXT | 9 |
| decline_reason | TEXT | 9 |
| channel | TEXT | fraud patterns (question 6); profile |
| merchant_category | TEXT | fraud |
