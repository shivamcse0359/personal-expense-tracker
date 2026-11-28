from pbixray import PBIXRay
r=PBIXRay('powerbi/PocketLedger.pbix')
t=r.get_table('Transactions')
print('Transactions:',len(t))
assert len(t)==155
t['month']=t['posted'].astype(str).str[:7]
t['net']=t['amount'].where(t['kind'].eq('Expense'),-t['amount'])
observed={k:int(v) for k,v in t.groupby('month')['net'].sum().items()}
assert list(observed.values())==[2290,2785,4254,2760,4149,1085],observed
assert list(t[t.kind.eq('Refund')].original_id)==['T0128']
print('Six PBIX monthly totals:', observed)
