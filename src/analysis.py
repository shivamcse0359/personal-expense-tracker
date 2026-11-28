"""Clean the synthetic export, build SQLite tables and reconcile six statement controls."""
import csv
import sqlite3
from collections import Counter
from datetime import date
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
RAW = ROOT / "data/raw"
OUT = ROOT / "reports"
CLEAN = ROOT / "data/clean"
def read(path):
    with path.open(newline="", encoding="utf-8-sig") as handle:
        return list(csv.DictReader(handle))

def write(path, fields, rows):
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", newline="", encoding="utf-8") as stream:
        writer = csv.DictWriter(stream, fieldnames=fields)
        writer.writeheader()
        writer.writerows(rows)

rules = {"Campus canteen":"Food","Chai stall":"Food","Metro recharge":"Travel",
         "Shared auto":"Travel","Print shop":"Study","Semester books":"Study",
         "Market groceries":"Groceries","Earphones":"Shopping"}
categories = set(rules.values()) | {"Uncategorised"}
raw, budgets = read(RAW/"expenses.csv"), read(RAW/"budgets.csv")
periods = {r["month"] for r in budgets}
seen, clean, audit, quarantine = {}, [], [], []
for line, row in enumerate(raw, 2):
    tx = row["tx_id"]
    def record(issue):
        audit.append({"source_line":line,"tx_id":tx,"rule":issue})
    if tx in seen:
        if seen[tx] != row:
            raise ValueError(f"Conflicting transaction {tx}")
        record("Repeated identical row")
        continue
    seen[tx] = row.copy()
    try:
        posted = date.fromisoformat(row["posted"])
        if not tx.strip() or not row["merchant"].strip():
            raise ValueError("Missing transaction or merchant")
        if row["posted"][:7] not in periods or row["kind"] not in {"Expense","Refund"}:
            raise ValueError("Unknown period or kind")
        amount = int(row["amount"])
        if amount <= 0:
            raise ValueError("Expected positive whole rupees")
    except ValueError as exc:
        quarantine.append(dict(row,reason=str(exc)))
        record("Quarantined")
        continue
    category = row["category"].strip().title()
    if category not in categories:
        category = rules.get(row["merchant"], "Uncategorised")
        record("Merchant lookup" if category != "Uncategorised" else "Kept unclassified")
    elif category != row["category"]:
        record("Normalised spelling")
    clean.append(dict(row,category=category))
by_id = {r["tx_id"]:r for r in clean}
refunds = Counter()
net = Counter()
for r in clean:
    amount = int(r["amount"])
    if r["kind"] == "Refund":
        purchase = by_id[r["original_id"]]
        refunds[purchase["tx_id"]] += amount
        assert purchase["kind"] == "Expense" and purchase["posted"] <= r["posted"]
        assert purchase["category"] == r["category"] and refunds[purchase["tx_id"]] <= int(purchase["amount"])
        amount = -amount
    net[r["posted"][:7]] += amount
write(CLEAN/"transactions.csv",raw[0],clean)
write(OUT/"audit.csv",["source_line","tx_id","rule"],audit)
write(OUT/"quarantine.csv",list(raw[0])+["reason"],quarantine)
db = sqlite3.connect(":memory:")
db.execute("PRAGMA foreign_keys=ON")
db.executescript((ROOT/"sql/schema.sql").read_text())
for table, rows in [("pl_budget",budgets),("pl_day",read(CLEAN/"calendar.csv")),
                    ("pl_category",read(CLEAN/"categories.csv")),("pl_tx",sorted(clean,key=lambda r:r["kind"]=="Refund"))]:
    keys = list(rows[0])
    query = "INSERT INTO "+table+" ("+",".join(keys)+") VALUES ("+",".join("?" for _ in keys)+")"
    db.executemany(query, [[row[k] or None for k in keys] for row in rows])
db.executescript((ROOT/"sql/views.sql").read_text())
for i,q in enumerate((ROOT/"sql/queries.sql").read_text().split(";"),1):
    if q.strip():
        cur = db.execute(q)
        names = [x[0] for x in cur.description]
        write(OUT/"sql_results"/f"q{i}.csv",names,[dict(zip(names,row)) for row in cur])
statement = {r["month"]:int(r["net"]) for r in read(RAW/"statement_totals.csv")}
sql = dict(db.execute("SELECT month, net FROM pl_monthly"))
assert set(statement)==set(sql) and not(set(net)-set(sql))
recon = [{"month":m,"statement":statement[m],"python":net[m],"sqlite":sql[m],"difference":sql[m]-statement[m]} for m in sorted(sql)]
write(OUT/"reconciliation.csv",recon[0],recon)
checks = {
  "Unique posting IDs":len(clean)==len(by_id),
  "Required category":all(r["category"] for r in clean),
  "Positive magnitudes":all(int(r["amount"])>0 for r in clean),
  "Valid ISO date":all(date.fromisoformat(r["posted"]).isoformat()==r["posted"] for r in clean),
  "Foreign keys":not db.execute("PRAGMA foreign_key_check").fetchall(),
  "Row accounting":len(raw)==len(clean)+len(quarantine)+sum(r["rule"]=="Repeated identical row" for r in audit),
  "Six monthly controls":len(sql)==6 and all(net[m]==sql[m]==statement[m] for m in sql),
  "Two budget breaches":[r[0] for r in db.execute("SELECT month FROM pl_monthly WHERE remaining<0 ORDER BY month")]==["2026-08","2026-10"],
  "Cross-month refund":any(r["kind"]=="Refund" and by_id[r["original_id"]]["posted"]=="2026-10-31" and r["posted"]=="2026-11-01" for r in clean),
  "Unknown spend":sum(int(r["amount"]) for r in clean if r["category"]=="Uncategorised")==140,
  "Gross less refunds":not db.execute("SELECT 1 FROM pl_monthly WHERE gross-refunds<>net").fetchone(),
  "Calendar coverage":db.execute("SELECT COUNT(*) FROM pl_day").fetchone()[0]==183}
write(OUT/"test_results.csv",["test","result"],[{"test":k,"result":"PASS" if v else "FAIL"} for k,v in checks.items()])
db.close()
for k,v in checks.items():
    print("PASS" if v else "FAIL",k)
if not all(checks.values()):
    raise SystemExit(1)
