CREATE TABLE pl_budget (
    month VARCHAR(7) PRIMARY KEY NOT NULL,
    budget INTEGER NOT NULL CHECK (budget >= 0)
);
CREATE TABLE pl_day (
    posted VARCHAR(10) PRIMARY KEY NOT NULL,
    month VARCHAR(7) NOT NULL REFERENCES pl_budget(month)
);
CREATE TABLE pl_category (
    category VARCHAR(32) PRIMARY KEY NOT NULL
);
CREATE TABLE pl_tx (
    tx_id VARCHAR(16) PRIMARY KEY NOT NULL,
    posted VARCHAR(10) NOT NULL REFERENCES pl_day(posted),
    merchant VARCHAR(80) NOT NULL,
    category VARCHAR(32) NOT NULL REFERENCES pl_category(category),
    kind VARCHAR(10) NOT NULL CHECK (kind IN ('Expense','Refund')),
    amount INTEGER NOT NULL CHECK (amount > 0),
    original_id VARCHAR(16) REFERENCES pl_tx(tx_id),
    CHECK ((kind='Expense' AND original_id IS NULL) OR
           (kind='Refund' AND original_id IS NOT NULL))
);
