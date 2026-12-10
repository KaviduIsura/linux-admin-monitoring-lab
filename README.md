# Linux Administration & Monitoring Lab

A hands-on Linux system administration and infrastructure monitoring project built using Ubuntu Server, Docker, Zabbix, Bash scripting, and Cron automation.

## Project Overview

This project demonstrates practical Linux administration skills through server configuration, system monitoring, automated backups, disk usage alerts, and scheduled maintenance tasks.

## Technologies Used

- Ubuntu Server 26.04 LTS
- Linux Shell (Bash)
- Docker and Docker Compose
- Zabbix 7.0
- PostgreSQL 16
- Cron
- SSH

## Project Features

### 1. Linux Server Administration
- Ubuntu Server installation and configuration.
- Remote server access using SSH.
- Linux directory and file management.
- Service management using systemd.

### 2. Infrastructure Monitoring with Zabbix
- Deployed Zabbix using Docker Compose.
- Configured PostgreSQL database.
- Connected a Linux monitoring agent.
- Monitored CPU, memory, and disk usage.
- Tested monitoring alerts by stopping the agent.

### 3. Automated Backup Script
- Created Bash script for compressed backups.
- Added timestamp-based backup filenames.
- Implemented backup logging.
- Configured automatic retention of the latest seven backups.
- Tested backup restoration.

### 4. Disk Monitoring Script
- Created a Bash script to monitor disk usage.
- Configured a default warning threshold of 80%.
- Generated timestamped disk usage alerts.
- Saved alerts to a log file.

### 5. Task Automation with Cron
- Scheduled disk monitoring every 15 minutes.
- Scheduled daily project backups at 1:00 AM.
- Verified scheduled command execution.

## Project Structure

```text
linux-admin-monitoring-lab/
│
├── docs/
│
├── evidence/
│
├── scripts/
│   ├── backup.sh
│   └── disk_alert.sh
│
├── zabbix/
│   └── docker-compose.yml
│
├── .gitignore
└── README.md
```

## Setup and Usage

### Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/linux-admin-monitoring-lab.git
cd linux-admin-monitoring-lab
```

### Start Zabbix

Create your own `zabbix/.env` file containing:

```env
DB_PASSWORD=YOUR_SECURE_PASSWORD
```

Then run:

```bash
cd zabbix
docker compose up -d
```

Open the Zabbix dashboard:

`http://localhost:8080`

### Run Backup Script

```bash
chmod +x scripts/backup.sh

./scripts/backup.sh "$HOME/linux-admin-monitoring-lab" "$HOME/backups/project"
```

### Run Disk Monitoring Script

```bash
chmod +x scripts/disk_alert.sh

./scripts/disk_alert.sh
```

Test with a lower threshold:

```bash
./scripts/disk_alert.sh 1
```

## Learning Outcomes

- Linux server administration.
- SSH remote management.
- Docker container management.
- Infrastructure monitoring with Zabbix.
- Bash scripting and automation.
- Backup and restore procedures.
- Disk monitoring and alert logging.
- Cron scheduling and task automation.

## Author

**Kavidu Isura Wijethunga**

- Portfolio: https://www.kaviduisura.me/
- GitHub: https://github.com/KaviduIsura
- LinkedIn: https://www.linkedin.com/in/kaviduisura

---

This project was developed as a practical Linux system administration and monitoring learning lab.

---

## Project Documentation

Detailed documentation is available below.

| Document | Description |
|---|---|
| [System Architecture](docs/architecture.md) | System architecture diagram, components and network communication |
| [Installation and Setup](docs/setup-guide.md) | Ubuntu Server, Docker and Zabbix installation |
| [Zabbix Monitoring](docs/zabbix-monitoring.md) | Host configuration, monitoring and troubleshooting |
| [Backup and Restore](docs/backup-and-restore.md) | Automated backups, restoration and retention |
| [Disk Monitoring](docs/disk-monitoring.md) | Disk utilization alerts, logging and Cron scheduling |

## Automation Schedule

| Task | Schedule |
|---|---|
| Disk usage monitoring | Every 15 minutes |
| Project backup | Daily at 1:00 AM (Asia/Colombo) |

## Testing and Validation

The project includes practical testing of:

- Zabbix agent availability and communication.
- Linux CPU, memory and filesystem monitoring.
- Backup archive creation and verification.
- Backup restoration in a separate test directory.
- Automatic backup retention.
- Disk usage alert generation.
- Cron-based scheduled execution.

## Security

- Environment variables and database passwords are excluded from Git.
- Backup archives and log files are excluded from Git.
- Backup directories use restricted file permissions.
- Zabbix services run in Docker containers.

## Author

**Kavidu Isura Wijethunga**

- Portfolio: [kaviduisura.me](https://www.kaviduisura.me/)
- GitHub: [KaviduIsura](https://github.com/KaviduIsura)
- LinkedIn: [kaviduisura](https://www.linkedin.com/in/kaviduisura)
