-- Start SQL*Plus / SQLcl in the project root. Use a fresh student schema.
WHENEVER SQLERROR EXIT FAILURE ROLLBACK
SET SQLBLANKLINES ON
SET SERVEROUTPUT ON
SET FEEDBACK ON
SPOOL pocketledger_oracle_run.log
@@01_schema.sql
@@02_load.sql
@sql/views.sql
@@03_budget_check.sql
@sql/queries.sql
@@04_verify.sql
SPOOL OFF
