"""Recreate the fictional input, including the controlled export faults (seed 42)."""
import calendar
import csv
import random
from collections import Counter
from pathlib import Path

raw = Path(__file__).resolve().parents[1] / "data/raw"
raw.mkdir(parents=True, exist_ok=True)
rng = random.Random(42)
shops = {
    "Campus canteen": ("Food",[35,55,65,80]),
    "Metro recharge": ("Travel",[150,200,300]),
    "Shared auto": ("Travel",[20,25,35]),
    "Print shop": ("Study",[24,40,60,75]),
    "Market groceries": ("Groceries",[180,240,320]),
    "Chai stall": ("Food",[15,20,30])
}
rows, limits, controls = [], [], Counter()
def add(day, merchant, category, kind, amount, parent=""):
    key = f"T{len(rows)+1:04d}"
    rows.append(dict(tx_id=key,posted=day,merchant=merchant,category=category,kind=kind,amount=amount,original_id=parent))
    controls[day[:7]] += amount if kind=="Expense" else -amount
    return key

def save(name, data):
    with (raw/name).open("w",encoding="utf-8",newline="") as stream:
        writer=csv.DictWriter(stream,fieldnames=data[0],lineterminator="\n")
        writer.writeheader()
        writer.writerows(data)

for month,limit in zip(range(6,12),[2400,2800,2800,3000,3200,3000]):
    ym=f"2026-{month:02d}"
    limits.append({"month":ym,"budget":limit})
    for _ in range(25):
        merchant=rng.choice(list(shops))
        category,prices=shops[merchant]
        day=rng.randint(1,calendar.monthrange(2026,month)[1])
        add(f"{ym}-{day:02d}",merchant,category,"Expense",rng.choice(prices))
    if month==8:
        add(ym+"-12","Semester books","Study","Expense",1250)
    if month==9:
        add(ym+"-22","Local counter","","Expense",85)
    if month==10:
        purchase=add(ym+"-31","Earphones","Shopping","Expense",1299)
    if month==11:
        add(ym+"-01","Earphones","Shopping","Refund",1299,purchase)
        add(ym+"-18","Local counter","","Expense",55)
save("statement_totals.csv",[{"month":m,"net":n} for m,n in sorted(controls.items())])
save("budgets.csv",limits)
for i in [1,8,22,47]:rows[i]["category"]=""
for i in [3,7,66]:rows[i]["category"]=" "+rows[i]["category"].upper()+" "
rows.extend([rows[4].copy(),rows[31].copy()])
for key,day,amount in [("ERR1","2026-09-31",90),("ERR2","2026-08-14",-60)]:
    rows.append(dict(tx_id=key,posted=day,merchant="Import error",category="",kind="Expense",amount=amount,original_id=""))
save("expenses.csv",rows)
