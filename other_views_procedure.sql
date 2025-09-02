--// Další Views pro ostatní hodnoty
--// Výkonnost poboček
CREATE VIEW branch_report AS
WITH branch_loans AS (
SELECT "BRANCH_ID", COUNT (loan_id_unique ) AS count_loans
FROM bank_loan_data
GROUP BY "BRANCH_ID"
),
branch_accounts AS (
SELECT "BRANCH_ID", COUNT (account_id_unique) AS count_accounts
FROM bank_account_data bad 
GROUP BY "BRANCH_ID"
)
SELECT bl."BRANCH_ID" AS branch_id,
count_loans,
count_accounts
FROM branch_loans bl
JOIN branch_accounts ba
	ON bl."BRANCH_ID" = ba."BRANCH_ID";

--// Tvorba view pro prezentaci zakládání účtů v čase
CREATE VIEW accounts_in_time AS
SELECT account_id_unique,
date_part('month', "ACCOUNT_OPEN_DATE") AS month,
date_part('year', "ACCOUNT_OPEN_DATE") AS "year"
FROM bank_account_data bad ;

--// Tvorba view pro průměr transakcí (lépe asi v power bi, v SQL snažší - pro mě) 
SELECT DISTINCT "TRANSCATION_TYPE" 
FROM bank_transacation_data btd ; --ověření názvů

CREATE VIEW transaction_per_person AS 
SELECT SUM (count_transfer + count_purchase + count_withdrawaL + count_deposit)/COUNT (DISTINCT id_customer) AS transaction_per_person
FROM tab_for_report tfr;