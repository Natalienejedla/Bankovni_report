--// Tabulka: bank_account
--openning_balance - přetypovat NUMERIC (10,3)
--open_date : přetypovat DATUM (DATE)
ALTER TABLE bank_account_data 
ALTER COLUMN "OPENING_BALANCE" TYPE numeric(10,3) USING "OPENING_BALANCE"::numeric(10,3),
ALTER COLUMN "ACCOUNT_OPEN_DATE" TYPE date USING "ACCOUNT_OPEN_DATE" :: date;

--// Tabulka: customer_data
--phone_number: přetypovat text
--DOB: přetypovat datum (DATE)
ALTER TABLE bank_customer_data 
ALTER COLUMN "Phone_Number" TYPE text USING "Phone_Number" ::text,
ALTER COLUMN "DOB" TYPE date USING "DOB" :: date;

--// Tabulka: transaction_data
--transaction_date : přetypovat datum (DATE)
--transaction_amount : přetypovat NUMERIC (12,3)

ALTER TABLE bank_transacation_data 
ALTER COLUMN "TRANSCATION_DATE" TYPE date USING "TRANSCATION_DATE" :: date,
ALTER COLUMN "TRANSCATION_AMOUNT" TYPE NUMERIC (12,3) USING "TRANSCATION_AMOUNT" :: NUMERIC (12,3);