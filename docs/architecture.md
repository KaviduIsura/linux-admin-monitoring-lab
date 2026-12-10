
# System Architecture

## Overview

This project uses Ubuntu Server, Docker Compose and Zabbix to provide a Linux monitoring and administration lab.

## Architecture Diagram

```mermaid
flowchart TB
    USER["Administrator"]

    subgraph WINDOWS["Windows 11 Host"]
        BROWSER["Web Browser"]
        TERMINAL["PowerShell / SSH Client"]
    end

    subgraph UBUNTU["Ubuntu Server Virtual Machine"]
        SSH["SSH Service :22"]

        subgraph DOCKER["Docker Compose Environment"]
            WEB["Zabbix Web Interface :8080"]
            SERVER["Zabbix Server :10051"]
            AGENT["Zabbix Agent 2 :10050"]
            DB[("PostgreSQL 16 Database")]
        end

        CRON["Cron Scheduler"]
        BACKUP["Backup Script"]
        DISK["Disk Alert Script"]
        STORAGE[("Backup Archives and Logs")]
    end

    USER --> BROWSER
    USER --> TERMINAL

    BROWSER -->|"Port forwarding :8080"| WEB
    TERMINAL -->|"SSH port forwarding :2222 to :22"| SSH

    WEB --> SERVER
    SERVER --> DB
    SERVER -->|"Agent checks"| AGENT

    CRON --> BACKUP
    CRON --> DISK
    BACKUP --> STORAGE
    DISK --> STORAGE
```

## Main Components

| Component | Purpose |
|---|---|
| Ubuntu Server | Linux server environment |
| VirtualBox | Virtual machine platform |
| Docker Compose | Runs the Zabbix services |
| Zabbix Server | Collects and processes monitoring data |
| Zabbix Web | Provides the monitoring interface |
| Zabbix Agent 2 | Supplies system monitoring metrics |
| PostgreSQL 16 | Stores Zabbix monitoring data |
| Cron | Schedules automated maintenance tasks |
| Bash Scripts | Automates backups and disk checks |

## Network Access

| Service | Port | Purpose |
|---|---:|---|
| SSH | 2222 (Windows forwarded to 22) | Remote server administration |
| Zabbix Web | 8080 | Monitoring dashboard |
| Zabbix Server | 10051 | Zabbix server communication |
| Zabbix Agent | 10050 | Agent monitoring communication |

## Data Flow

1. The administrator accesses Ubuntu Server using SSH.
2. The administrator accesses Zabbix through a web browser.
3. Zabbix Web communicates with Zabbix Server.
4. Zabbix Server retrieves monitoring metrics from Zabbix Agent 2.
5. PostgreSQL stores monitoring information.
6. Cron executes backup and disk monitoring scripts on schedule.
7. Backup archives and script logs are stored in designated directories.
