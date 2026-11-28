CREATE VIEW pl_ledger AS
SELECT t.*, d.month, CASE WHEN t.kind='Refund' THEN -t.amount ELSE t.amount END AS signed_amount
FROM pl_tx t JOIN pl_day d ON d.posted=t.posted;

CREATE VIEW pl_monthly AS
SELECT b.month, b.budget,
       COALESCE(SUM(CASE WHEN l.kind='Expense' THEN l.amount ELSE 0 END),0) AS gross,
       COALESCE(SUM(CASE WHEN l.kind='Refund' THEN l.amount ELSE 0 END),0) AS refunds,
       COALESCE(SUM(l.signed_amount),0) AS net,
       b.budget-COALESCE(SUM(l.signed_amount),0) AS remaining
FROM pl_budget b LEFT JOIN pl_ledger l ON b.month=l.month
GROUP BY b.month, b.budget;
