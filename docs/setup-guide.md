
# Installation and Setup Guide

## 1. Project Requirements

The lab was built using:

- Windows 11 host machine
- Oracle VirtualBox
- Ubuntu Server 26.04 LTS
- Docker Engine
- Docker Compose
- Git

## 2. Ubuntu Server Setup

1. Create an Ubuntu Server virtual machine in VirtualBox.
2. Install Ubuntu Server.
3. Create a Linux user account.
4. Enable OpenSSH Server during installation.
5. Update the system.

```bash
sudo apt update
sudo apt upgrade -y
```

## 3. Install Docker

Install Docker Engine and the Docker Compose plugin using the official Docker Ubuntu installation instructions.

Verify the installation:

```bash
sudo docker --version
sudo docker compose version
```

Verify the Docker service:

```bash
sudo systemctl status docker
```

## 4. Configure SSH Access

Enable SSH:

```bash
sudo systemctl enable --now ssh
```

Check SSH status:

```bash
sudo systemctl status ssh
```

Configure VirtualBox port forwarding:

| Setting | Value |
|---|---|
| Protocol | TCP |
| Host IP | 127.0.0.1 |
| Host Port | 2222 |
| Guest Port | 22 |

Connect from Windows PowerShell:

```powershell
ssh labadmin@127.0.0.1 -p 2222
```

Replace `labadmin` with your Ubuntu username if different.

## 5. Clone the Project

```bash
git clone https://github.com/KaviduIsura/linux-admin-monitoring-lab.git
cd linux-admin-monitoring-lab
```

## 6. Configure Environment Variables

Create the Zabbix environment file:

```bash
nano zabbix/.env
```

Add a secure database password:

```env
DB_PASSWORD=YOUR_SECURE_PASSWORD
```

Save the file and restrict its permissions:

```bash
chmod 600 zabbix/.env
```

Do not commit this file to Git.

## 7. Deploy Zabbix

Navigate to the Zabbix directory:

```bash
cd zabbix
```

Validate the Docker Compose configuration:

```bash
sudo docker compose config --quiet
```

Start the services:

```bash
sudo docker compose up -d
```

Check the containers:

```bash
sudo docker compose ps
```

## 8. Access Zabbix

Open the following address from the Windows host:

`http://localhost:8080`

Complete the initial setup and configure the monitoring host.

Use a secure administrator password.

## 9. Configure Automation

Make sure the scripts are executable:

```bash
chmod +x scripts/backup.sh
chmod +x scripts/disk_alert.sh
```

Configure Cron jobs using:

```bash
crontab -e
```

Refer to the backup and disk monitoring documentation for the scheduled commands.

## 10. Verify the Installation

Confirm the following:

- Ubuntu Server is accessible through SSH.
- Docker services are running.
- Zabbix Web Interface is accessible.
- The `lab-agent` host is monitored.
- Agent communication returns `1`.
- Backup scripts create compressed archives.
- Restore testing succeeds.
- Disk monitoring generates alerts.
- Cron executes scheduled tasks.
