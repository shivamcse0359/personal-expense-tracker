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
