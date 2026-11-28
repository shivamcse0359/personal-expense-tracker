CREATE OR REPLACE FUNCTION pl_budget_status(p_month IN VARCHAR2)
RETURN VARCHAR2 IS
    v_remaining NUMBER;
BEGIN
    SELECT remaining INTO v_remaining FROM pl_monthly WHERE month=p_month;
    IF v_remaining < 0 THEN RETURN 'BREACH'; END IF;
    RETURN 'WITHIN';
EXCEPTION
    WHEN NO_DATA_FOUND THEN RAISE_APPLICATION_ERROR(-20001,'Unknown month ' || p_month);
END;
/
SHOW ERRORS
SELECT month, net, budget, remaining, pl_budget_status(month) AS status
FROM pl_monthly ORDER BY month;
