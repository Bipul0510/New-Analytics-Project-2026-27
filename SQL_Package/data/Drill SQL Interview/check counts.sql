-- Compare with the row counts in the setup section of the guide.
SELECT 'bank_solo.accounts' AS table_name, COUNT(*) AS row_count FROM bank_solo.accounts UNION ALL
SELECT 'bank_solo.branches' AS table_name, COUNT(*) AS row_count FROM bank_solo.branches UNION ALL
SELECT 'bank_solo.customers' AS table_name, COUNT(*) AS row_count FROM bank_solo.customers UNION ALL
SELECT 'bank_solo.loan_payments' AS table_name, COUNT(*) AS row_count FROM bank_solo.loan_payments UNION ALL
SELECT 'bank_solo.loans' AS table_name, COUNT(*) AS row_count FROM bank_solo.loans UNION ALL
SELECT 'bank_solo.transactions' AS table_name, COUNT(*) AS row_count FROM bank_solo.transactions
ORDER BY table_name;
