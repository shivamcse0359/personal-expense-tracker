# Data quality

159 raw rows became 155 accepted postings. Two identical copies were logged. Two invalid records were quarantined (31 September and a negative magnitude). Four missing labels used merchant lookup, three labels were normalised and two unknown purchases worth ₹140 were retained. Each monthly statement total matches Python, SQLite and the native Oracle checks. See audit.csv, quarantine.csv, reconciliation.csv and Oracle_Verification.txt.
