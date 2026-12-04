#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
command -v psql >/dev/null || { echo 'Please install PostgreSQL first.' >&2; exit 1; }
# Intentionally create *new* versioned databases; never overwrite a prior project.
dbs=(clinical_lab_v2 edc_lab_v2 lims_lab_v2 reconciliation_lab_v2)
for db in "${dbs[@]}"; do
  if sudo -u postgres psql -X -At -d postgres -c "SELECT 1 FROM pg_database WHERE datname='$db'" | grep -qx 1; then
    echo "Database '$db' already exists. No changes made. Review before proceeding." >&2
    exit 1
  fi
done
for db in "${dbs[@]}"; do sudo -u postgres createdb "$db"; done
for entry in clinical_lab_v2:01_clinical.sql edc_lab_v2:02_edc.sql lims_lab_v2:03_lims.sql reconciliation_lab_v2:04_reconciliation.sql; do
  db="${entry%%:*}"; file="${entry#*:}"
  echo "Loading $db"
  sudo -u postgres psql -X -v ON_ERROR_STOP=1 -d "$db" -f "sql/$file" >/dev/null
done
sudo -u postgres psql -X -v ON_ERROR_STOP=1 -d reconciliation_lab_v2 -f sql/06_verify.sql
