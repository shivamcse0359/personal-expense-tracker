-- Q1. Which months exceeded the limit?
SELECT m.*, CASE WHEN remaining < 0 THEN 'BREACH' ELSE 'WITHIN' END AS status
FROM pl_monthly m ORDER BY month;
-- Q2. Which categories account for the largest purchases?
SELECT category, SUM(amount) AS gross FROM pl_tx WHERE kind='Expense'
GROUP BY category ORDER BY gross DESC;
-- Q3. Where did net spend change most from the preceding month?
SELECT month, net, net-LAG(net) OVER (ORDER BY month) AS change_in_net
FROM pl_monthly ORDER BY month;
-- Q4. Which refunds crossed a month boundary?
SELECT r.tx_id AS refund_id, r.original_id, p.posted AS purchased, r.posted AS refunded,
       r.amount FROM pl_ledger r JOIN pl_ledger p ON p.tx_id=r.original_id
WHERE r.kind='Refund' AND r.month<>p.month ORDER BY r.posted;
-- Q5. Which merchants contribute to the unlabelled total?
SELECT merchant, COUNT(*) AS entries, SUM(signed_amount) AS net FROM pl_ledger
WHERE category='Uncategorised' GROUP BY merchant ORDER BY net DESC;
-- Q6. Which purchase was the largest in each month, including ties?
SELECT month, merchant, amount, tx_id FROM (
    SELECT l.*, DENSE_RANK() OVER (PARTITION BY month ORDER BY amount DESC) AS price_rank
    FROM pl_ledger l WHERE kind='Expense'
) ranked WHERE price_rank=1 ORDER BY month, tx_id;
-- Q7. Did a charge or a credit cause the daily net movement?
SELECT posted, month, SUM(signed_amount) AS daily_net, COUNT(*) AS entries
FROM pl_ledger GROUP BY posted, month ORDER BY posted;
