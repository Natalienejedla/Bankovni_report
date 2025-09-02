--// Tvorba finálního view
--// CUSTOMER agregace (tvorba view kvůli snadnému vytvoření kohort - následně spojení v finálním view)
CREATE VIEW customer_agg AS
WITH age_calculation AS (
SELECT current_date,
"CUSTOMER_ID",
"DOB",
DATE_PART ('year', AGE( current_date, "DOB" )) AS age_today
FROM bank_customer_data
)
SELECT  "CUSTOMER_ID", 
"DOB",
age_today,
current_date,
  CASE 
  	WHEN "age_today" BETWEEN 20 AND 30 THEN '20-30'
  	WHEN "age_today" BETWEEN 31 AND 40 THEN '30-40'
  	WHEN "age_today" BETWEEN 41 AND 50 THEN '40-50'
  	WHEN "age_today" BETWEEN 51 AND 60 THEN '50-60'
  	WHEN "age_today" BETWEEN 61 AND 70 THEN '60-70'
  	WHEN "age_today" BETWEEN 71 AND 80 THEN '70-80'
  	WHEN "age_today" > 80 THEN 'Up to 80'
  END AS cohorts
FROM age_calculation;

--// Tvorba finálního view

CREATE VIEW aggregation_final AS
--// LOAN agregace
WITH loan_agg AS (
SELECT "CUSTOMER_ID" AS customer_id_loan, COUNT (loan_id_unique ) AS count_loan, SUM ("LOAN_AMOUNT") AS sum_loan
FROM bank_loan_data bld 
GROUP BY "CUSTOMER_ID" 
ORDER BY "CUSTOMER_ID"
),
--// ACCOUNT agregace 
account_agg AS (
SELECT "CUSTOMER_ID" AS customer_id_account ,
"ACCOUNT_ID",
SUM (CASE WHEN "ACCOUNT_TYPE" LIKE 'Checking' THEN 1 ELSE NULL END ) AS count_checking,
SUM (CASE WHEN "ACCOUNT_TYPE" LIKE 'Fixed Deposit' THEN 1 ELSE NULL END ) AS count_f_deposit,
SUM (CASE WHEN "ACCOUNT_TYPE" LIKE 'Savings' THEN 1 ELSE NULL END ) AS count_savings,
SUM (CASE WHEN "ACCOUNT_STATUS" LIKE 'Active' THEN 1 ELSE NULL END ) AS count_active,
SUM (CASE WHEN "ACCOUNT_STATUS" LIKE 'Pending' THEN 1 ELSE NULL END ) AS count_pending,
SUM (CASE WHEN "ACCOUNT_STATUS" LIKE 'Closed' THEN 1 ELSE NULL END ) AS count_closed
FROM bank_account_data bad 
GROUP BY "CUSTOMER_ID", "ACCOUNT_ID"
),
--// TRANSCATION AGREGACE
transcation_agg AS (
SELECT "ACCOUNT_ID" AS account_id_transcation ,
SUM ("TRANSCATION_AMOUNT") AS sum_amount_transcation,
SUM (CASE WHEN "TRANSCATION_MEDIA" LIKE 'Credit_Card' THEN 1 ELSE NULL END ) AS count_credit_card,
SUM (CASE WHEN "TRANSCATION_MEDIA" LIKE 'Debit_Card' THEN 1 ELSE NULL END ) AS count_debit_card,
SUM (CASE WHEN "TRANSCATION_MEDIA" LIKE 'Cash' THEN 1 ELSE NULL END ) AS count_cash,
SUM (CASE WHEN "TRANSCATION_MEDIA" LIKE 'CHECK' THEN 1 ELSE NULL END ) AS count_check,
SUM (CASE WHEN "TRANSCATION_TYPE" LIKE 'Transfer' THEN 1 ELSE NULL END ) AS count_transfer,
SUM (CASE WHEN "TRANSCATION_TYPE" LIKE 'Purchase' THEN 1 ELSE NULL END ) AS count_purchase,
SUM (CASE WHEN "TRANSCATION_TYPE" LIKE 'Withdrawal' THEN 1 ELSE NULL END ) AS count_withdrawal,
SUM (CASE WHEN "TRANSCATION_TYPE" LIKE 'Deposit' THEN 1 ELSE NULL END ) AS count_deposit
FROM bank_transacation_data btd
GROUP BY "ACCOUNT_ID"
)
SELECT customer_id_account AS customer_id,
count_loan,
sum_loan,
count_checking,
count_f_deposit,
count_savings,
count_active,
count_pending,
count_closed,
sum_amount_transcation,
count_credit_card,
count_debit_card,
count_cash,
count_check,
count_transfer,
count_purchase,
count_withdrawal,
count_deposit
FROM account_agg aa
JOIN transcation_agg ta
	ON aa."ACCOUNT_ID" = ta."account_id_transcation"
JOIN loan_agg la
	ON aa."customer_id_account" = la."customer_id_loan";

--// Kontrola před finální podobou view
SELECT COUNT (*)
FROM aggregation_final
WHERE customer_id_account <> customer_id_loan
AND "ACCOUNT_ID" <> account_id_transcation;

--// Finální propojení s view věkových kohort
CREATE VIEW tab_for_report AS	
SELECT  "CUSTOMER_ID" AS id_customer, 
"DOB",
age_today,
current_date,
cohorts,
count_loan,
sum_loan,
count_checking,
count_f_deposit,
count_savings,
count_active,
count_pending,
count_closed,
sum_amount_transcation,
count_credit_card,
count_debit_card,
count_cash,
count_check,
count_transfer,
count_purchase,
count_withdrawal,
count_deposit
FROM customer_agg ca
JOIN aggregation_final af
	ON ca."CUSTOMER_ID" = af.customer_id;
