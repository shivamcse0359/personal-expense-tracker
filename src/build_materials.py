"""Build the evaluator pack from validated results. Requires reportlab and openpyxl."""
from pathlib import Path
from xml.sax.saxutils import escape
import csv, json, sqlite3, subprocess, sys
from reportlab.lib import colors
from reportlab.lib.pagesizes import A4
from reportlab.lib.styles import getSampleStyleSheet, ParagraphStyle
from reportlab.platypus import SimpleDocTemplate, Paragraph, Spacer, Table, TableStyle, Image, PageBreak
from openpyxl import Workbook
from openpyxl.styles import Font, PatternFill
from openpyxl.utils import get_column_letter

root=Path(__file__).resolve().parents[1]
def rows(path):
    with (root/path).open(newline="",encoding="utf8") as f:
        return list(csv.reader(f))
styles=getSampleStyleSheet()
styles.add(ParagraphStyle("LedgerTitle",fontName="Times-Roman",fontSize=29,leading=33,textColor=colors.HexColor("#1c5342"),spaceAfter=12))
def title(text):return Paragraph(escape(text),styles["LedgerTitle"])
def para(text):return Paragraph(escape(text),styles["BodyText"])
def head(text):return Paragraph(escape(text),styles["Heading2"])
def table(data):
    t=Table(data,hAlign="LEFT",repeatRows=1)
    t.setStyle(TableStyle([("BACKGROUND",(0,0),(-1,0),colors.HexColor("#205d4c")),("TEXTCOLOR",(0,0),(-1,0),colors.white),("ROWBACKGROUNDS",(0,1),(-1,-1),[colors.HexColor("#f2f4e9"),colors.white]),("FONTSIZE",(0,0),(-1,-1),9),("TOPPADDING",(0,0),(-1,-1),6),("BOTTOMPADDING",(0,0),(-1,-1),6)]))
    return t
def make(filename,story):
    d=SimpleDocTemplate(str(root/"docs"/filename),pagesize=A4,title=filename,author="Pocket Ledger",leftMargin=42,rightMargin=42,topMargin=55,bottomMargin=50)
    def footer(c,doc):
        c.setFillColor(colors.HexColor("#205d4c"));c.setFont("Helvetica-Bold",9)
        c.drawString(42,810,"POCKET LEDGER");c.setFont("Helvetica",8);c.drawString(42,28,"Student expense study   /   synthetic INR ledger");c.drawRightString(550,28,str(doc.page))
    d.build(story,onFirstPage=footer,onLaterPages=footer)
syn=[title("Personal Expense Tracker and Budget Dashboard"),head("Problem"),para("A student pays for earphones on 31 October and receives a refund on 1 November. Assigning the credit to the purchase month can hide a real breach. Repeated rows and missing categories can also distort monthly spending."),head("Objectives and scope"),para("Track each posted expense or credit, reconcile six monthly closing totals, flag over-budget months in Oracle and let a reader drill from a trend or category to the receipts. The study uses one fictional commuter, whole rupees and one allowance per month."),head("Data and tools"),para("Python validates the CSVs and applies the merchant rules. SQLite runs a portable mirror. Oracle stores the dimensions and facts, then a PL/SQL function checks each month's balance. Power BI uses monthly and category filters. The offline viewer packages the same sample for a short demonstration."),head("Work plan"),table([["Week","Milestone"],["1","Problem, acceptance criteria and KPI definitions"],["2","Generate six months of student spending"],["3","Clean and reconcile the import"],["4","Create tables and check budget outcomes in Oracle"],["5","Build report pages and inspect the refund"],["6","Test totals and prepare the evidence"]]),head("Expected outcome"),para("A reviewer can explain a breach using the exact postings that caused it.")]
make("01_Synopsis.pdf",syn)
make("02_SRS.pdf",[title("Software requirements"),head("Users and assumptions"),para("A student reviews a monthly allowance. An evaluator reproduces the totals. Dates use ISO notation. Amounts are positive magnitudes. Refunds point to their purchases and use their own posting date."),head("Functional requirements"),table([["ID","Requirement","Evidence"],["FR1","Preserve each incoming row or log its exclusion","audit.csv, quarantine.csv"],["FR2","Resolve a known merchant or retain an unknown label","Clean transactions"],["FR3","Apply the credit to the posting month","T0128 and T0154"],["FR4","Flag overspending only when net exceeds the limit","Oracle function"],["FR5","Filter by month or category and inspect receipts","Power BI pages"],["FR6","Match all six statement totals","reconciliation.csv"]]),head("Non-functional requirements"),para("NFR1: identical sample inputs produce identical outputs. NFR2: every accepted transaction resolves its date and category. NFR3: the offline viewer runs without network access. NFR4: monetary totals are integral rupees and every monthly difference is zero."),head("Acceptance scenario"),para("Clear filters and verify 17,323 INR net. October is 4,149 INR against 3,200 INR. November is 1,085 INR after its 1,299 INR refund. The category drillthrough connects the pair. Missing or conflicting IDs fail validation.")])
ledger=rows("reports/monthly.csv")
summary=[title("The refund that crossed a month"),para("Personal Expense Tracker and Budget Dashboard"),head("Abstract"),para("155 accepted postings over six fictional months produced 18,622 INR of purchases and 1,299 INR of refunds. August and October exceeded their limits. All six Oracle results agreed with their independent statement controls."),Image(str(root/"reports/screenshots/Offline_Overview.png"),width=505,height=284),head("Business questions"),para("Which months went over budget? Which purchases caused the gaps? Which categories dominate? What moved across a month boundary? How much money was unclassified?"),PageBreak(),title("Data, controls and model"),para("The raw export contains 159 rows. Two duplicate copies were logged and two invalid entries quarantined. Four missing labels were recovered from merchant names. Two remain unclassified, worth 140 INR. Three labels needed whitespace and case correction."),Image(str(root/"docs/ER_Diagram.png"),width=495,height=224),head("KPI definitions"),para("Gross sums debit magnitudes. Refunds sum credit magnitudes. Net equals gross less refunds. Headroom equals budget less net. A negative headroom triggers a breach. Gross category shares avoid negative pie slices in refund months."),PageBreak(),title("Six months of evidence"),table(ledger),Spacer(1,18),head("Interpretation"),para("The 1,299 INR earphones lifted October from 2,850 to 4,149 INR, against a 3,200 INR limit. Their credit arrived on 1 November. November gross purchases were 2,384 INR, even though net dropped to 1,085 INR."),para("Semester books cost 1,250 INR in August; even excluding them, August would have been 204 INR over budget. Groceries and travel together accounted for 66.7% of purchase value."),head("Tests and limitations"),para("Python checks row accounting, category values, references and monthly totals. Oracle ran the DDL, loads, views, PL/SQL function and six assertions. See reports/Oracle_Verification.txt for native evidence. The fictional sample cannot establish real student habits. The native Power BI report was exported after refresh. The embedded 155 transactions reproduce all six statement totals. See reports/PowerBI_Verification.txt."),head("Conclusion"),para("Using the posting month for each cash movement reproduces all six closing balances and explains why a refunded purchase can still cause an earlier budget breach.")]
make("03_Project_Report.pdf",summary)
wb=Workbook();ws=wb.active;ws.title="Field dictionary"
for r in [["Table","Column","Rule"],["pl_tx","tx_id","Unique posting ID"],["pl_tx","posted","Validated calendar date"],["pl_tx","merchant","Required merchant label"],["pl_tx","category","Known label or Uncategorised"],["pl_tx","kind","Expense or Refund"],["pl_tx","amount","Positive whole rupees"],["pl_tx","original_id","Purchase reference on a refund"],["pl_category","category","One distinct category"],["pl_day","posted","One row per date"],["pl_day","month","Budget month of posting"],["pl_budget","month","One row per statement month"],["pl_budget","budget","Nonnegative monthly limit"],["pl_monthly","net","Gross less refunds"],["pl_monthly","remaining","Budget less net"]]: ws.append(r)
ws.freeze_panes="A2";ws.auto_filter.ref=ws.dimensions
for i,w in enumerate([23,25,50],1):ws.column_dimensions[get_column_letter(i)].width=w
for c in ws[1]:c.font=Font(color="FFFFFF",bold=True);c.fill=PatternFill("solid",fgColor="205D4C")
wb.save(root/"docs/Data_Dictionary.xlsx")
cells=[]
def md(t):cells.append(dict(cell_type="markdown",metadata={},source=[t]))
def code(t):
    import io,contextlib
    f=io.StringIO()
    with contextlib.redirect_stdout(f):exec(t,scope)
    cells.append(dict(cell_type="code",metadata={},execution_count=1+sum(c["cell_type"]=="code" for c in cells),source=t.splitlines(True),outputs=[dict(output_type="stream",name="stdout",text=f.getvalue().splitlines(True))]))
scope={}
md("# Pocket Ledger | month-end review\nCompare signed cash movement with six independent closing totals.")
code("from pathlib import Path\nimport csv\nroot=Path.cwd()\nif root.name=='notebooks': root=root.parent\ndef read(path):\n    with (root/path).open(encoding='utf8', newline='') as f: return list(csv.DictReader(f))\ntx=read('data/clean/transactions.csv')\nprint('Posted entries:',len(tx))")
md("## Follow the earphones\nThe same purchase and linked credit belong to different months.")
code("for r in tx:\n    if r['merchant']=='Earphones': print(r['posted'], r['tx_id'], r['kind'], r['amount'], r['original_id'])")
md("## Reconcile each month\nApply the sign once, then compare Python against the pre-fault statement.")
code("for r in read('data/raw/statement_totals.csv'):\n    total=sum(int(x['amount'])*(1 if x['kind']=='Expense' else -1) for x in tx if x['posted'].startswith(r['month']))\n    assert total==int(r['net'])\n    print(r['month'],total,'matched')")
md("## Finding\nOctober exceeded its budget by 949 INR. November's 1,299 INR refund lowered net spend without changing October.")
for i,c in enumerate(cells):c["id"]=f"ledger-{i}"
(root/"notebooks").mkdir(exist_ok=True)
(root/"notebooks/Analysis.ipynb").write_text(json.dumps(dict(cells=cells,nbformat=4,nbformat_minor=5,metadata={"kernelspec":{"name":"python3","display_name":"Python 3","language":"python"}}),indent=2))
