
#!/usr/bin/env bash

set -euo pipefail

# Disk usage warning threshold
THRESHOLD="${1:-80}"

# Log file
LOG="$HOME/disk_alert.log"

echo "Checking disk usage (threshold: ${THRESHOLD}%)..."

# Check disk usage and detect high usage
df -P -x tmpfs -x devtmpfs | awk -v threshold="$THRESHOLD" '
NR > 1 {
    usage = $5
    gsub("%", "", usage)

    if (usage >= threshold) {
        print "ALERT: " $6 " is using " usage "%"
    }
}' | while IFS= read -r alert; do
    echo "$(date '+%Y-%m-%d %H:%M:%S') $alert" | tee -a "$LOG"
done

echo "Disk check completed."
