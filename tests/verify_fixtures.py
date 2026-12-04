#!/usr/bin/env python3
"""Verify synthetic Phase 1 source CSVs and expected reconciliation statuses."""
import csv
from pathlib import Path
root=Path(__file__).resolve().parents[1]
def read(name):
    with (root/'data'/name).open(newline='') as f: return list(csv.DictReader(f))
p=read('clinical_patients.csv'); enc=read('clinical_encounters.csv')
s=read('edc_subjects.csv'); v=read('edc_visits.csv'); l=read('lims_samples.csv'); m=read('subject_map.csv')
assert tuple(map(len,(p,enc,s,v,l,m)))==(150,150,150,147,148,150)
assert len({r['patient_id'] for r in p})==150
assert len({r['subject_id'] for r in s})==150
assert len({r['sample_id'] for r in l})==148
assert len({r['subject_id'] for r in m})==150
assert {r['patient_id'] for r in m}=={r['patient_id'] for r in p}
assert {r['subject_id'] for r in m}=={r['subject_id'] for r in s}
vl={r['subject_id']:r['reported_assay'] for r in v}
ll={r['sample_id']:r['assay_result'] for r in l}
statuses=[]
for row in m:
    if row['sample_id'] not in ll: status='MISSING_LIMS'
    elif row['subject_id'] not in vl: status='MISSING_EDC'
    elif ll[row['sample_id']]!=vl[row['subject_id']]: status='VALUE_MISMATCH'
    else:status='MATCH'
    statuses.append(status)
from collections import Counter
counts=Counter(statuses)
expected={'MATCH':137,'VALUE_MISMATCH':8,'MISSING_EDC':3,'MISSING_LIMS':2}
assert counts==expected,(counts,expected)
assert read('edc_export.csv')==v
assert read('lims_export.csv')==l
assert read('clinical_export.csv')==enc
# Also confirm SQL seed files contain each expected mapping and source key.
sqls={n:(root/'sql'/n).read_text() for n in ['01_clinical.sql','02_edc.sql','03_lims.sql','04_reconciliation.sql']}
for row in p: assert "'"+row['patient_id']+"'" in sqls['01_clinical.sql']
for row in s: assert "'"+row['subject_id']+"'" in sqls['02_edc.sql']
for row in l: assert "'"+row['sample_id']+"'" in sqls['03_lims.sql']
for row in m: assert "'"+row['patient_id']+"'" in sqls['04_reconciliation.sql']
print('Fixture consistency checks PASSED')
for key in ['MATCH','VALUE_MISMATCH','MISSING_EDC','MISSING_LIMS']:
 print(f'  {key}: {counts[key]}')
print('  Mapped subjects: 150')
