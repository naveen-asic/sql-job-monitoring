#!/bin/bash
set -euo pipefail

mkdir -p logs

if [ ! -f reports/open_incidents.txt ]; then
    echo "ERROR: Run monitor.sh first."
    exit 1
fi

if grep -q '|HIGH|' reports/open_incidents.txt; then
    echo "$(date '+%F %T') ALERT: High severity incident detected" | tee -a logs/alerts.log
    grep '|HIGH|' reports/open_incidents.txt | tee -a logs/alerts.log
else
    echo "$(date '+%F %T') No high severity incidents" | tee -a logs/alerts.log
fi
