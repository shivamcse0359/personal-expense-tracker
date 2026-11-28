SET SERVEROUTPUT ON
SET SQLBLANKLINES ON
WHENEVER SQLERROR EXIT FAILURE ROLLBACK
CREATE TABLE pl_budget (
    month VARCHAR2(7) PRIMARY KEY NOT NULL,
    budget NUMBER(12,0) NOT NULL CHECK (budget >= 0)
);
CREATE TABLE pl_day (
    posted DATE PRIMARY KEY NOT NULL,
    month VARCHAR2(7) NOT NULL REFERENCES pl_budget(month)
);
CREATE TABLE pl_category (
    category VARCHAR2(32) PRIMARY KEY NOT NULL
);
CREATE TABLE pl_tx (
    tx_id VARCHAR2(16) PRIMARY KEY NOT NULL,
    posted DATE NOT NULL REFERENCES pl_day(posted),
    merchant VARCHAR2(80) NOT NULL,
    category VARCHAR2(32) NOT NULL REFERENCES pl_category(category),
    kind VARCHAR2(10) NOT NULL CHECK (kind IN ('Expense','Refund')),
    amount NUMBER(12,0) NOT NULL CHECK (amount > 0),
    original_id VARCHAR2(16) REFERENCES pl_tx(tx_id),
    CHECK ((kind='Expense' AND original_id IS NULL) OR
           (kind='Refund' AND original_id IS NOT NULL))
);

SET DEFINE OFF
WHENEVER SQLERROR EXIT FAILURE ROLLBACK
INSERT INTO pl_budget (month, budget) VALUES ('2026-06', 2400);
INSERT INTO pl_budget (month, budget) VALUES ('2026-07', 2800);
INSERT INTO pl_budget (month, budget) VALUES ('2026-08', 2800);
INSERT INTO pl_budget (month, budget) VALUES ('2026-09', 3000);
INSERT INTO pl_budget (month, budget) VALUES ('2026-10', 3200);
INSERT INTO pl_budget (month, budget) VALUES ('2026-11', 3000);
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-06-01', '2026-06');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-06-02', '2026-06');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-06-03', '2026-06');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-06-04', '2026-06');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-06-05', '2026-06');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-06-06', '2026-06');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-06-07', '2026-06');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-06-08', '2026-06');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-06-09', '2026-06');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-06-10', '2026-06');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-06-11', '2026-06');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-06-12', '2026-06');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-06-13', '2026-06');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-06-14', '2026-06');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-06-15', '2026-06');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-06-16', '2026-06');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-06-17', '2026-06');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-06-18', '2026-06');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-06-19', '2026-06');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-06-20', '2026-06');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-06-21', '2026-06');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-06-22', '2026-06');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-06-23', '2026-06');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-06-24', '2026-06');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-06-25', '2026-06');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-06-26', '2026-06');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-06-27', '2026-06');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-06-28', '2026-06');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-06-29', '2026-06');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-06-30', '2026-06');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-07-01', '2026-07');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-07-02', '2026-07');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-07-03', '2026-07');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-07-04', '2026-07');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-07-05', '2026-07');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-07-06', '2026-07');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-07-07', '2026-07');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-07-08', '2026-07');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-07-09', '2026-07');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-07-10', '2026-07');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-07-11', '2026-07');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-07-12', '2026-07');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-07-13', '2026-07');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-07-14', '2026-07');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-07-15', '2026-07');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-07-16', '2026-07');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-07-17', '2026-07');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-07-18', '2026-07');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-07-19', '2026-07');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-07-20', '2026-07');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-07-21', '2026-07');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-07-22', '2026-07');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-07-23', '2026-07');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-07-24', '2026-07');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-07-25', '2026-07');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-07-26', '2026-07');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-07-27', '2026-07');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-07-28', '2026-07');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-07-29', '2026-07');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-07-30', '2026-07');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-07-31', '2026-07');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-08-01', '2026-08');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-08-02', '2026-08');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-08-03', '2026-08');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-08-04', '2026-08');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-08-05', '2026-08');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-08-06', '2026-08');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-08-07', '2026-08');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-08-08', '2026-08');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-08-09', '2026-08');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-08-10', '2026-08');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-08-11', '2026-08');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-08-12', '2026-08');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-08-13', '2026-08');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-08-14', '2026-08');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-08-15', '2026-08');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-08-16', '2026-08');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-08-17', '2026-08');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-08-18', '2026-08');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-08-19', '2026-08');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-08-20', '2026-08');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-08-21', '2026-08');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-08-22', '2026-08');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-08-23', '2026-08');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-08-24', '2026-08');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-08-25', '2026-08');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-08-26', '2026-08');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-08-27', '2026-08');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-08-28', '2026-08');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-08-29', '2026-08');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-08-30', '2026-08');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-08-31', '2026-08');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-09-01', '2026-09');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-09-02', '2026-09');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-09-03', '2026-09');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-09-04', '2026-09');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-09-05', '2026-09');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-09-06', '2026-09');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-09-07', '2026-09');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-09-08', '2026-09');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-09-09', '2026-09');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-09-10', '2026-09');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-09-11', '2026-09');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-09-12', '2026-09');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-09-13', '2026-09');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-09-14', '2026-09');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-09-15', '2026-09');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-09-16', '2026-09');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-09-17', '2026-09');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-09-18', '2026-09');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-09-19', '2026-09');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-09-20', '2026-09');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-09-21', '2026-09');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-09-22', '2026-09');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-09-23', '2026-09');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-09-24', '2026-09');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-09-25', '2026-09');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-09-26', '2026-09');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-09-27', '2026-09');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-09-28', '2026-09');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-09-29', '2026-09');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-09-30', '2026-09');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-10-01', '2026-10');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-10-02', '2026-10');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-10-03', '2026-10');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-10-04', '2026-10');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-10-05', '2026-10');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-10-06', '2026-10');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-10-07', '2026-10');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-10-08', '2026-10');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-10-09', '2026-10');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-10-10', '2026-10');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-10-11', '2026-10');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-10-12', '2026-10');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-10-13', '2026-10');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-10-14', '2026-10');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-10-15', '2026-10');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-10-16', '2026-10');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-10-17', '2026-10');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-10-18', '2026-10');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-10-19', '2026-10');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-10-20', '2026-10');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-10-21', '2026-10');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-10-22', '2026-10');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-10-23', '2026-10');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-10-24', '2026-10');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-10-25', '2026-10');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-10-26', '2026-10');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-10-27', '2026-10');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-10-28', '2026-10');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-10-29', '2026-10');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-10-30', '2026-10');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-10-31', '2026-10');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-11-01', '2026-11');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-11-02', '2026-11');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-11-03', '2026-11');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-11-04', '2026-11');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-11-05', '2026-11');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-11-06', '2026-11');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-11-07', '2026-11');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-11-08', '2026-11');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-11-09', '2026-11');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-11-10', '2026-11');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-11-11', '2026-11');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-11-12', '2026-11');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-11-13', '2026-11');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-11-14', '2026-11');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-11-15', '2026-11');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-11-16', '2026-11');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-11-17', '2026-11');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-11-18', '2026-11');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-11-19', '2026-11');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-11-20', '2026-11');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-11-21', '2026-11');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-11-22', '2026-11');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-11-23', '2026-11');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-11-24', '2026-11');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-11-25', '2026-11');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-11-26', '2026-11');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-11-27', '2026-11');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-11-28', '2026-11');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-11-29', '2026-11');
INSERT INTO pl_day (posted, month) VALUES (DATE '2026-11-30', '2026-11');
INSERT INTO pl_category (category) VALUES ('Food');
INSERT INTO pl_category (category) VALUES ('Groceries');
INSERT INTO pl_category (category) VALUES ('Shopping');
INSERT INTO pl_category (category) VALUES ('Study');
INSERT INTO pl_category (category) VALUES ('Travel');
INSERT INTO pl_category (category) VALUES ('Uncategorised');
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0001', DATE '2026-06-04', 'Chai stall', 'Food', 'Expense', 15, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0002', DATE '2026-06-09', 'Chai stall', 'Food', 'Expense', 15, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0003', DATE '2026-06-05', 'Metro recharge', 'Travel', 'Expense', 300, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0004', DATE '2026-06-22', 'Campus canteen', 'Food', 'Expense', 35, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0005', DATE '2026-06-14', 'Market groceries', 'Groceries', 'Expense', 180, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0006', DATE '2026-06-03', 'Campus canteen', 'Food', 'Expense', 55, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0007', DATE '2026-06-17', 'Metro recharge', 'Travel', 'Expense', 300, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0008', DATE '2026-06-18', 'Campus canteen', 'Food', 'Expense', 55, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0009', DATE '2026-06-21', 'Chai stall', 'Food', 'Expense', 30, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0010', DATE '2026-06-14', 'Market groceries', 'Groceries', 'Expense', 180, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0011', DATE '2026-06-19', 'Print shop', 'Study', 'Expense', 60, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0012', DATE '2026-06-25', 'Campus canteen', 'Food', 'Expense', 55, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0013', DATE '2026-06-14', 'Chai stall', 'Food', 'Expense', 20, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0014', DATE '2026-06-05', 'Shared auto', 'Travel', 'Expense', 20, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0015', DATE '2026-06-04', 'Shared auto', 'Travel', 'Expense', 20, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0016', DATE '2026-06-04', 'Print shop', 'Study', 'Expense', 60, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0017', DATE '2026-06-20', 'Shared auto', 'Travel', 'Expense', 25, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0018', DATE '2026-06-24', 'Campus canteen', 'Food', 'Expense', 80, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0019', DATE '2026-06-04', 'Market groceries', 'Groceries', 'Expense', 240, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0020', DATE '2026-06-18', 'Campus canteen', 'Food', 'Expense', 65, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0021', DATE '2026-06-20', 'Chai stall', 'Food', 'Expense', 20, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0022', DATE '2026-06-07', 'Market groceries', 'Groceries', 'Expense', 320, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0023', DATE '2026-06-02', 'Campus canteen', 'Food', 'Expense', 55, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0024', DATE '2026-06-03', 'Shared auto', 'Travel', 'Expense', 20, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0025', DATE '2026-06-13', 'Campus canteen', 'Food', 'Expense', 65, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0026', DATE '2026-07-21', 'Print shop', 'Study', 'Expense', 60, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0027', DATE '2026-07-12', 'Metro recharge', 'Travel', 'Expense', 200, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0028', DATE '2026-07-22', 'Metro recharge', 'Travel', 'Expense', 200, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0029', DATE '2026-07-30', 'Chai stall', 'Food', 'Expense', 30, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0030', DATE '2026-07-03', 'Chai stall', 'Food', 'Expense', 30, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0031', DATE '2026-07-06', 'Chai stall', 'Food', 'Expense', 30, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0032', DATE '2026-07-08', 'Chai stall', 'Food', 'Expense', 15, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0033', DATE '2026-07-13', 'Print shop', 'Study', 'Expense', 60, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0034', DATE '2026-07-23', 'Chai stall', 'Food', 'Expense', 30, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0035', DATE '2026-07-22', 'Metro recharge', 'Travel', 'Expense', 200, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0036', DATE '2026-07-08', 'Campus canteen', 'Food', 'Expense', 35, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0037', DATE '2026-07-13', 'Shared auto', 'Travel', 'Expense', 25, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0038', DATE '2026-07-07', 'Campus canteen', 'Food', 'Expense', 65, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0039', DATE '2026-07-21', 'Metro recharge', 'Travel', 'Expense', 200, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0040', DATE '2026-07-29', 'Print shop', 'Study', 'Expense', 75, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0041', DATE '2026-07-09', 'Metro recharge', 'Travel', 'Expense', 150, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0042', DATE '2026-07-24', 'Metro recharge', 'Travel', 'Expense', 300, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0043', DATE '2026-07-09', 'Market groceries', 'Groceries', 'Expense', 320, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0044', DATE '2026-07-14', 'Market groceries', 'Groceries', 'Expense', 320, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0045', DATE '2026-07-12', 'Print shop', 'Study', 'Expense', 40, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0046', DATE '2026-07-17', 'Metro recharge', 'Travel', 'Expense', 200, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0047', DATE '2026-07-25', 'Campus canteen', 'Food', 'Expense', 35, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0048', DATE '2026-07-05', 'Campus canteen', 'Food', 'Expense', 55, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0049', DATE '2026-07-14', 'Chai stall', 'Food', 'Expense', 30, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0050', DATE '2026-07-13', 'Campus canteen', 'Food', 'Expense', 80, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0051', DATE '2026-08-15', 'Market groceries', 'Groceries', 'Expense', 320, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0052', DATE '2026-08-18', 'Shared auto', 'Travel', 'Expense', 20, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0053', DATE '2026-08-24', 'Chai stall', 'Food', 'Expense', 15, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0054', DATE '2026-08-29', 'Chai stall', 'Food', 'Expense', 30, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0055', DATE '2026-08-25', 'Shared auto', 'Travel', 'Expense', 35, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0056', DATE '2026-08-04', 'Shared auto', 'Travel', 'Expense', 25, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0057', DATE '2026-08-06', 'Print shop', 'Study', 'Expense', 75, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0058', DATE '2026-08-31', 'Campus canteen', 'Food', 'Expense', 65, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0059', DATE '2026-08-25', 'Market groceries', 'Groceries', 'Expense', 180, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0060', DATE '2026-08-30', 'Market groceries', 'Groceries', 'Expense', 180, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0061', DATE '2026-08-10', 'Chai stall', 'Food', 'Expense', 30, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0062', DATE '2026-08-20', 'Market groceries', 'Groceries', 'Expense', 180, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0063', DATE '2026-08-12', 'Metro recharge', 'Travel', 'Expense', 150, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0064', DATE '2026-08-31', 'Market groceries', 'Groceries', 'Expense', 320, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0065', DATE '2026-08-20', 'Campus canteen', 'Food', 'Expense', 65, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0066', DATE '2026-08-01', 'Print shop', 'Study', 'Expense', 24, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0067', DATE '2026-08-29', 'Shared auto', 'Travel', 'Expense', 25, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0068', DATE '2026-08-02', 'Metro recharge', 'Travel', 'Expense', 150, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0069', DATE '2026-08-31', 'Market groceries', 'Groceries', 'Expense', 180, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0070', DATE '2026-08-24', 'Campus canteen', 'Food', 'Expense', 80, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0071', DATE '2026-08-25', 'Campus canteen', 'Food', 'Expense', 55, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0072', DATE '2026-08-22', 'Metro recharge', 'Travel', 'Expense', 200, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0073', DATE '2026-08-06', 'Market groceries', 'Groceries', 'Expense', 240, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0074', DATE '2026-08-28', 'Market groceries', 'Groceries', 'Expense', 320, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0075', DATE '2026-08-31', 'Print shop', 'Study', 'Expense', 40, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0076', DATE '2026-08-12', 'Semester books', 'Study', 'Expense', 1250, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0077', DATE '2026-09-25', 'Market groceries', 'Groceries', 'Expense', 320, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0078', DATE '2026-09-07', 'Chai stall', 'Food', 'Expense', 30, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0079', DATE '2026-09-13', 'Shared auto', 'Travel', 'Expense', 35, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0080', DATE '2026-09-12', 'Chai stall', 'Food', 'Expense', 20, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0081', DATE '2026-09-15', 'Market groceries', 'Groceries', 'Expense', 180, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0082', DATE '2026-09-08', 'Metro recharge', 'Travel', 'Expense', 150, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0083', DATE '2026-09-01', 'Shared auto', 'Travel', 'Expense', 35, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0084', DATE '2026-09-08', 'Market groceries', 'Groceries', 'Expense', 320, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0085', DATE '2026-09-01', 'Metro recharge', 'Travel', 'Expense', 150, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0086', DATE '2026-09-21', 'Chai stall', 'Food', 'Expense', 15, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0087', DATE '2026-09-03', 'Metro recharge', 'Travel', 'Expense', 150, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0088', DATE '2026-09-03', 'Shared auto', 'Travel', 'Expense', 35, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0089', DATE '2026-09-09', 'Metro recharge', 'Travel', 'Expense', 300, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0090', DATE '2026-09-07', 'Print shop', 'Study', 'Expense', 40, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0091', DATE '2026-09-30', 'Chai stall', 'Food', 'Expense', 30, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0092', DATE '2026-09-16', 'Market groceries', 'Groceries', 'Expense', 180, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0093', DATE '2026-09-26', 'Print shop', 'Study', 'Expense', 75, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0094', DATE '2026-09-04', 'Metro recharge', 'Travel', 'Expense', 150, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0095', DATE '2026-09-14', 'Chai stall', 'Food', 'Expense', 20, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0096', DATE '2026-09-14', 'Print shop', 'Study', 'Expense', 75, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0097', DATE '2026-09-02', 'Chai stall', 'Food', 'Expense', 30, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0098', DATE '2026-09-21', 'Chai stall', 'Food', 'Expense', 15, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0099', DATE '2026-09-13', 'Campus canteen', 'Food', 'Expense', 65, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0100', DATE '2026-09-08', 'Campus canteen', 'Food', 'Expense', 55, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0101', DATE '2026-09-18', 'Metro recharge', 'Travel', 'Expense', 200, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0102', DATE '2026-09-22', 'Local counter', 'Uncategorised', 'Expense', 85, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0103', DATE '2026-10-14', 'Metro recharge', 'Travel', 'Expense', 150, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0104', DATE '2026-10-15', 'Shared auto', 'Travel', 'Expense', 20, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0105', DATE '2026-10-15', 'Campus canteen', 'Food', 'Expense', 35, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0106', DATE '2026-10-21', 'Campus canteen', 'Food', 'Expense', 35, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0107', DATE '2026-10-30', 'Campus canteen', 'Food', 'Expense', 55, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0108', DATE '2026-10-14', 'Metro recharge', 'Travel', 'Expense', 200, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0109', DATE '2026-10-07', 'Print shop', 'Study', 'Expense', 75, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0110', DATE '2026-10-06', 'Campus canteen', 'Food', 'Expense', 80, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0111', DATE '2026-10-13', 'Campus canteen', 'Food', 'Expense', 65, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0112', DATE '2026-10-10', 'Print shop', 'Study', 'Expense', 75, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0113', DATE '2026-10-31', 'Chai stall', 'Food', 'Expense', 30, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0114', DATE '2026-10-22', 'Market groceries', 'Groceries', 'Expense', 320, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0115', DATE '2026-10-05', 'Print shop', 'Study', 'Expense', 40, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0116', DATE '2026-10-07', 'Shared auto', 'Travel', 'Expense', 20, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0117', DATE '2026-10-24', 'Market groceries', 'Groceries', 'Expense', 320, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0118', DATE '2026-10-24', 'Campus canteen', 'Food', 'Expense', 65, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0119', DATE '2026-10-02', 'Campus canteen', 'Food', 'Expense', 80, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0120', DATE '2026-10-30', 'Market groceries', 'Groceries', 'Expense', 320, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0121', DATE '2026-10-02', 'Metro recharge', 'Travel', 'Expense', 300, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0122', DATE '2026-10-28', 'Campus canteen', 'Food', 'Expense', 55, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0123', DATE '2026-10-20', 'Campus canteen', 'Food', 'Expense', 35, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0124', DATE '2026-10-28', 'Chai stall', 'Food', 'Expense', 15, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0125', DATE '2026-10-04', 'Print shop', 'Study', 'Expense', 40, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0126', DATE '2026-10-20', 'Market groceries', 'Groceries', 'Expense', 180, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0127', DATE '2026-10-03', 'Market groceries', 'Groceries', 'Expense', 240, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0128', DATE '2026-10-31', 'Earphones', 'Shopping', 'Expense', 1299, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0129', DATE '2026-11-19', 'Chai stall', 'Food', 'Expense', 30, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0130', DATE '2026-11-11', 'Market groceries', 'Groceries', 'Expense', 240, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0131', DATE '2026-11-22', 'Metro recharge', 'Travel', 'Expense', 300, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0132', DATE '2026-11-08', 'Shared auto', 'Travel', 'Expense', 25, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0133', DATE '2026-11-05', 'Print shop', 'Study', 'Expense', 60, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0134', DATE '2026-11-11', 'Print shop', 'Study', 'Expense', 24, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0135', DATE '2026-11-15', 'Campus canteen', 'Food', 'Expense', 35, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0136', DATE '2026-11-18', 'Campus canteen', 'Food', 'Expense', 55, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0137', DATE '2026-11-09', 'Market groceries', 'Groceries', 'Expense', 180, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0138', DATE '2026-11-29', 'Shared auto', 'Travel', 'Expense', 20, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0139', DATE '2026-11-12', 'Metro recharge', 'Travel', 'Expense', 200, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0140', DATE '2026-11-15', 'Metro recharge', 'Travel', 'Expense', 300, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0141', DATE '2026-11-10', 'Chai stall', 'Food', 'Expense', 30, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0142', DATE '2026-11-17', 'Chai stall', 'Food', 'Expense', 15, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0143', DATE '2026-11-27', 'Chai stall', 'Food', 'Expense', 30, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0144', DATE '2026-11-30', 'Shared auto', 'Travel', 'Expense', 35, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0145', DATE '2026-11-29', 'Campus canteen', 'Food', 'Expense', 55, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0146', DATE '2026-11-04', 'Shared auto', 'Travel', 'Expense', 20, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0147', DATE '2026-11-18', 'Chai stall', 'Food', 'Expense', 15, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0148', DATE '2026-11-10', 'Shared auto', 'Travel', 'Expense', 35, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0149', DATE '2026-11-23', 'Metro recharge', 'Travel', 'Expense', 200, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0150', DATE '2026-11-22', 'Metro recharge', 'Travel', 'Expense', 300, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0151', DATE '2026-11-17', 'Shared auto', 'Travel', 'Expense', 25, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0152', DATE '2026-11-29', 'Shared auto', 'Travel', 'Expense', 20, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0153', DATE '2026-11-21', 'Campus canteen', 'Food', 'Expense', 80, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0155', DATE '2026-11-18', 'Local counter', 'Uncategorised', 'Expense', 55, NULL);
INSERT INTO pl_tx (tx_id, posted, merchant, category, kind, amount, original_id) VALUES ('T0154', DATE '2026-11-01', 'Earphones', 'Shopping', 'Refund', 1299, 'T0128');
COMMIT;
SET DEFINE ON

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
