
# Disk Monitoring and Alert Guide

## 1. Overview

This project includes a Bash script that monitors Linux filesystem disk utilization and generates alerts when usage reaches a configured threshold.

Script location:

`scripts/disk_alert.sh`

## 2. Disk Usage Monitoring

The script uses the Linux `df` command to check filesystem utilization.

It excludes temporary filesystems such as `tmpfs` and `devtmpfs`.

### Run the disk monitoring script

```bash
./scripts/disk_alert.sh
```

The default alert threshold is 80%.

### Set a custom threshold

```bash
./scripts/disk_alert.sh 90
```

This sets the alert threshold to 90%.

## 3. Alert Output

When filesystem usage reaches or exceeds the configured threshold, the script generates an alert.

Example:

```text
Checking disk usage (threshold: 80%)...
ALERT: / is using 85%
Disk check completed.
```

The actual output depends on the server's disk usage.

## 4. Logging

Alerts are recorded in:

`~/disk_alert.log`

To inspect the log:

```bash
cat ~/disk_alert.log
```

## 5. Automated Monitoring with Cron

The project runs the disk monitoring script every 15 minutes.

Cron configuration:

```cron
*/15 * * * * /home/labadmin/linux-admin-monitoring-lab/scripts/disk_alert.sh >> /home/labadmin/disk_cron.log 2>&1
```

To view the Cron output:

```bash
cat ~/disk_cron.log
```

## 6. Testing

The script was tested using:

```bash
./scripts/disk_alert.sh
```

A lower threshold was also used to verify alert generation:

```bash
./scripts/disk_alert.sh 1
```

This test confirmed that the script can detect filesystems exceeding the specified threshold.

## 7. Troubleshooting

### Script permission denied

Make the script executable:

```bash
chmod +x scripts/disk_alert.sh
```

### No alerts displayed

Check current disk usage:

```bash
df -h
```

If filesystem utilization is below the configured threshold, no alert is expected.

### Check Cron service

```bash
sudo systemctl status cron
```

### Review monitoring logs

```bash
tail -n 50 ~/disk_cron.log
```

## 8. Limitations

- Alerts are written to local log files; no email or external notification integration is configured.
- The script monitors filesystem utilization, not disk health.
- Temporary filesystems are excluded from monitoring.
