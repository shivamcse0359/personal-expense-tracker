CREATE TABLE pl_budget (
    month TEXT PRIMARY KEY NOT NULL,
    budget INTEGER NOT NULL CHECK (budget >= 0)
);
CREATE TABLE pl_day (
    posted TEXT PRIMARY KEY NOT NULL,
    month TEXT NOT NULL REFERENCES pl_budget(month)
);
CREATE TABLE pl_category (
    category TEXT PRIMARY KEY NOT NULL
);
CREATE TABLE pl_tx (
    tx_id TEXT PRIMARY KEY NOT NULL,
    posted TEXT NOT NULL REFERENCES pl_day(posted),
    merchant TEXT NOT NULL,
    category TEXT NOT NULL REFERENCES pl_category(category),
    kind TEXT NOT NULL CHECK (kind IN ('Expense','Refund')),
    amount INTEGER NOT NULL CHECK (amount > 0),
    original_id TEXT REFERENCES pl_tx(tx_id),
    CHECK ((kind='Expense' AND original_id IS NULL) OR
           (kind='Refund' AND original_id IS NOT NULL))
);
