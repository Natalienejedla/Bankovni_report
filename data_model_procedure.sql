--// TVORBA MODELU
--PRIMARY KEYS
ALTER TABLE bank_customer_data 
ADD CONSTRAINT pk_customer PRIMARY KEY ("CUSTOMER_ID");

ALTER TABLE bank_branch_data 
ADD CONSTRAINT pk_branch PRIMARY KEY ("BRANCH_ID");

ALTER TABLE bank_account_data 
ADD COLUMN account_id_unique BIGSERIAL PRIMARY KEY;

ALTER TABLE bank_loan_data 
ADD COLUMN loan_id_unique BIGSERIAL PRIMARY KEY;

ALTER TABLE bank_transacation_data
ADD COLUMN transaction_id_unique BIGSERIAL PRIMARY KEY;

--FOREIGN KEYS
ALTER TABLE bank_account_data 
ADD CONSTRAINT fk_customer
FOREIGN KEY ("CUSTOMER_ID") REFERENCES bank_customer_data ("CUSTOMER_ID");

ALTER TABLE bank_loan_data 
ADD CONSTRAINT fk_loan
FOREIGN KEY ("CUSTOMER_ID") REFERENCES bank_customer_data ("CUSTOMER_ID");

ALTER TABLE bank_loan_data 
ADD CONSTRAINT fk_branch
FOREIGN KEY ("BRANCH_ID") REFERENCES bank_branch_data ("BRANCH_ID");

--MŮSTEK ACCOUNT
CREATE TABLE account_unique AS
SELECT DISTINCT "ACCOUNT_ID"
FROM bank_account_data;

--PRIMARY KEY
ALTER TABLE account_unique
ADD CONSTRAINT pk_ac PRIMARY KEY ("ACCOUNT_ID");

--FOREIGN KEY
ALTER TABLE bank_transacation_data 
ADD CONSTRAINT fk_au
FOREIGN KEY ("ACCOUNT_ID") REFERENCES account_unique ("ACCOUNT_ID");

ALTER TABLE bank_account_data 
ADD CONSTRAINT fk_au
FOREIGN KEY ("ACCOUNT_ID") REFERENCES account_unique ("ACCOUNT_ID");

CREATE INDEX idx_acc_customer   ON bank_account_data ("CUSTOMER_ID");
CREATE INDEX idx_loan_customer  ON bank_loan_data ("CUSTOMER_ID");
CREATE INDEX idx_loan_branch    ON bank_loan_data ("BRANCH_ID");
CREATE INDEX idx_tx_account     ON bank_transaction_data ("ACCOUNT_ID");
CREATE INDEX idx_acc_account    ON bank_account_data ("ACCOUNT_ID");


--// ÚPRAVA DAT (prováděna dříve než datový model, pro přehlednost řazeno opačně)
--// Data nejsou jedinečná. Jelikož syntetická, stažená z internetu, bez možnosti konzultace a řádné opravy, natvrdo smazána
DELETE FROM bank_customer_data  AS a
USING bank_customer_data AS b
WHERE a.ctid > b.ctid
AND a."CUSTOMER_ID" = b."CUSTOMER_ID";

DELETE FROM bank_branch_data  AS a
USING bank_branch_data AS b
WHERE a.ctid > b.ctid
AND a."BRANCH_ID" = b."BRANCH_ID";
