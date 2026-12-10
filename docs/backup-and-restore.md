
# Backup and Restore Guide

## 1. Overview

This project includes a Bash backup script that creates compressed archives of Linux directories and project files.

The script supports:
- Automated compressed backups using tar and gzip.
- Timestamped backup filenames.
- Backup activity logging.
- Automatic retention of the latest seven backup archives.
- Restoration of archived files.

## 2. Backup Script

Location:

`scripts/backup.sh`

### Back up the Linux /etc directory

```bash
./scripts/backup.sh /etc "$HOME/backups"
```

The script uses sudo to read protected system configuration files.

### Back up the project directory

```bash
./scripts/backup.sh "$HOME/linux-admin-monitoring-lab" "$HOME/backups/project"
```

### Backup output

Example:

`backup_2026-12-10_10-44-08.tar.gz`

Backup logs are stored in:

`backup.log`

## 3. Verify Backup Archives

List available backups:

```bash
ls -lh ~/backups/project/
```

Inspect an archive without extracting it:

```bash
tar -tzf ~/backups/project/backup_FILENAME.tar.gz
```

Replace `backup_FILENAME.tar.gz` with the actual archive filename.

## 4. Restore a Backup

Create a restoration directory:

```bash
mkdir -p ~/restore-test
```

Extract an archive:

```bash
tar -xzf ~/backups/backup_FILENAME.tar.gz -C ~/restore-test
```

Inspect the restored files:

```bash
ls -la ~/restore-test/
```

**Important:** Restore system configuration backups into a separate test directory first. Do not overwrite live system files without checking the contents and permissions.

## 5. Backup Retention

The backup script retains the latest seven backup archives.

Older archives are automatically removed when a new backup is created.

## 6. Automated Backup Scheduling

The project uses Cron to execute a daily project backup at 1:00 AM.

Example Cron entry:

```cron
0 1 * * * /home/labadmin/linux-admin-monitoring-lab/scripts/backup.sh /home/labadmin/linux-admin-monitoring-lab /home/labadmin/backups/project >> /home/labadmin/backup_cron.log 2>&1
```

The Ubuntu server timezone is configured as `Asia/Colombo`.

## 7. Security Considerations

- Backup directories should have restricted permissions.
- Backup archives may contain sensitive configuration information.
- Backup archives and logs must not be committed to Git.
- Store backups securely and maintain additional copies when required.
