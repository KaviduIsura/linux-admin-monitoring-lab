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
