-- Expected values come from the sample statement captured before cleaning.
DECLARE
  v_net NUMBER;
  PROCEDURE check_month(m VARCHAR2, expected_net NUMBER, expected_flag VARCHAR2) IS
  BEGIN
    SELECT net INTO v_net FROM pl_monthly WHERE month=m;
    IF v_net<>expected_net OR pl_budget_status(m)<>expected_flag THEN
       RAISE_APPLICATION_ERROR(-20002,'Mismatch in ' || m);
    END IF;
    DBMS_OUTPUT.PUT_LINE(m || ' PASS   net=' || v_net || '   ' || pl_budget_status(m));
  END;
BEGIN
  check_month('2026-06',2290,'WITHIN');
  check_month('2026-07',2785,'WITHIN');
  check_month('2026-08',4254,'BREACH');
  check_month('2026-09',2760,'WITHIN');
  check_month('2026-10',4149,'BREACH');
  check_month('2026-11',1085,'WITHIN');
END;
/
