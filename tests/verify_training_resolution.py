#!/usr/bin/env python3
"""Pure Python consistency check for synthetic discrepancy cases and mock resolution."""
import csv
from collections import Counter
from decimal import Decimal
from pathlib import Path
root=Path(__file__).resolve().parents[1]
def read(name):
 with (root/'data'/name).open(newline='') as f:return list(csv.DictReader(f))
m=read('subject_map.csv'); edc={r['subject_id']:r for r in read('edc_visits.csv')}
lims={r['sample_id']:r for r in read('lims_samples.csv')}
clinic={r['patient_id']:r for r in read('clinical_encounters.csv')}
cases=read('discrepancy_training_cases.csv')
assert len(m)==150 and len(cases)==13
assert len(set(r['subject_id'] for r in cases))==13
counts=Counter()
for r in m:
 a=edc.get(r['subject_id']); b=lims.get(r['sample_id']); c=clinic.get(r['patient_id']);assert c
 if not b:status='MISSING_LIMS'
 elif not a:status='MISSING_EDC'
 elif Decimal(a['reported_assay'])!=Decimal(b['assay_result']):status='VALUE_MISMATCH'
 elif c['encounter_date']!=a['visit_date'] or c['encounter_date']!=b['collection_date']:status='DATE_MISMATCH'
 else:status='MATCH'
 counts[status]+=1
assert counts=={'MATCH':137,'VALUE_MISMATCH':8,'MISSING_EDC':3,'MISSING_LIMS':2},counts
assert Counter(r['category'] for r in cases)=={'VALUE_MISMATCH':8,'MISSING_EDC':3,'MISSING_LIMS':2}
# Work on in-memory copies only: training proposed repairs are NOT source-level changes.
for d in cases:
 sid,pid,smp=d['subject_id'],d['patient_id'],d['sample_id'];value=d['proposed_assay'];dt=d['reference_date']
 assert clinic[pid]['encounter_date']==dt
 if d['category']=='VALUE_MISMATCH':
  assert edc[sid]['reported_assay']!=value and lims[smp]['assay_result']==value
  edc[sid]={**edc[sid],'reported_assay':value}
 elif d['category']=='MISSING_EDC':
  assert sid not in edc and smp in lims
  edc[sid]={'subject_id':sid,'reported_assay':value,'visit_date':dt}
 elif d['category']=='MISSING_LIMS':
  assert smp not in lims and sid in edc
  lims[smp]={'sample_id':smp,'assay_result':value,'collection_date':dt}
 else:raise AssertionError(d)
for r in m:
 a=edc[r['subject_id']];b=lims[r['sample_id']];c=clinic[r['patient_id']]
 assert Decimal(a['reported_assay'])==Decimal(b['assay_result'])
 assert c['encounter_date']==a['visit_date']==b['collection_date']
print('PASS: baseline 137 matches, 8 mismatches, 3 missing EDC, 2 missing LIMS')
print('PASS: 13 synthetic training cases map uniquely to the 13 discrepancies')
print('PASS: preview in memory reconciles 150/150 subjects after proposed training corrections')
print('NOTE: no source CSV, PostgreSQL source databases, or clinical records were changed')
