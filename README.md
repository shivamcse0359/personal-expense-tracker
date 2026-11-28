# Pocket Ledger

Personal Expense Tracker and Budget Dashboard · Synthetic student spending · June–November 2026

A pair of earphones cost ₹1,299 on 31 October. The refund arrived on 1 November. Shopping nets to zero over the two months, but October closed ₹949 over budget. The report follows both postings back to their receipts.

## Open the project

- Download the repository ZIP, extract it, and open [PocketLedger.html](PocketLedger.html). Select **Trace both entries**. It runs offline.
- Explore the [three-page Power BI project](powerbi/PocketLedger.pbip) in Windows Power BI Desktop. Keep the neighbouring report and semantic model directories together. Refresh, check October and November, then save as PocketLedger.pbix. The [native Power BI Desktop report](powerbi/PocketLedger.pbix) is included and contains the full sample.
- To recreate the synthetic input, run `python src/01_generate_data.py`. Run `python src/analysis.py` to regenerate the clean ledger, seven SQLite query tables, audit trail, 12 tests and reconciliation using only the Python standard library.
- In an empty Oracle schema, use SQL*Plus from the project root and run `@sql/oracle/run.sql`. The [standalone SQL script](sql/oracle/Run_All.sql) also works without nested file paths. [Six-month native Oracle evidence](reports/Oracle_Verification.txt).

## What the sample shows

| Measure | Value |
|---|---:|
| Purchases | ₹18,622 |
| Refunds | ₹1,299 |
| Net spend | ₹17,323 |
| Total budget | ₹17,200 |
| Over budget | August ₹1,454 and October ₹949 |
| Accepted postings | 155 of 159 raw export rows |

The category pie uses positive purchases. The trend subtracts credits in the posting month. A monthly allowance is compared with the total for the month, without rollover. Two duplicate copies were logged and two invalid entries quarantined. Unclassified expenses remain in the totals. [Analysis and insights](reports/Insights.md).

The data is fictional and was generated with seed 42 before adding export faults. The code, documentation and synthetic example were prepared with AI assistance. Native Oracle ran on Oracle Database Free. The offline viewer, downloadable native report and editable Power BI project source are all included. The exported model matched all six monthly statement totals.

## Files for review

[Project report](docs/03_Project_Report.pdf) · [Synopsis](docs/01_Synopsis.pdf) · [SRS](docs/02_SRS.pdf) · [ER diagram](docs/ER_Diagram.png) · [Data dictionary](docs/Data_Dictionary.xlsx) · [Notebook](notebooks/Analysis.ipynb) · [Narrated demo](demo/PocketLedger_Demo.mp4) · [Viva practice](docs/Viva_Hinglish.md)
