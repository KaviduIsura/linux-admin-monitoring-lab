
# Zabbix Monitoring Guide

## 1. Overview

This project uses Zabbix 7.0 to monitor an Ubuntu Linux server environment.

Zabbix is deployed using Docker Compose with PostgreSQL as its database.

The deployment includes:

- Zabbix Server
- Zabbix Web Interface
- Zabbix Agent 2
- PostgreSQL 16

## 2. Docker Compose Services

Configuration file:

`zabbix/docker-compose.yml`

| Service | Purpose |
|---|---|
| zabbix-db | Stores monitoring data |
| zabbix-server | Processes monitoring information |
| zabbix-web | Provides the web interface |
| zabbix-agent | Collects Linux system metrics |

## 3. Start Zabbix Services

Navigate to the Zabbix directory:

```bash
cd ~/linux-admin-monitoring-lab/zabbix
```

Start all services:

```bash
sudo docker compose up -d
```

Check service status:

```bash
sudo docker compose ps
```

## 4. Access the Web Interface

Open the following URL from the Windows host:

`http://localhost:8080`

Sign in using your configured Zabbix administrator account.

## 5. Host Configuration

A monitoring host named `lab-agent` was configured in Zabbix.

Configuration details:

- Host name: `lab-agent`
- Host group: Linux servers
- Template: Linux by Zabbix agent
- Agent interface: DNS
- Agent DNS name: `zabbix-agent`
- Agent port: `10050`

The host uses the Zabbix Agent 2 Docker service to provide monitoring information.

## 6. Monitoring Metrics

The Linux monitoring template provides information about:

- CPU utilization
- Memory utilization
- Filesystem utilization
- System availability
- Other Linux performance metrics

These metrics can be viewed through Latest data and Graphs in Zabbix.

## 7. Verify Agent Communication

Run the following command from the Zabbix project directory:

```bash
sudo docker compose exec zabbix-server zabbix_get -s zabbix-agent -p 10050 -k agent.ping
```

Expected output:

```text
1
```

A result of `1` confirms that the agent is responding.

## 8. Test Monitoring Availability

Stop the agent:

```bash
sudo docker compose stop zabbix-agent
```

After the monitoring interval, Zabbix should report an agent availability problem.

Restart the agent:

```bash
sudo docker compose start zabbix-agent
```

Verify the agent response again using the `zabbix_get` command.

## 9. View Container Logs

View all service logs:

```bash
sudo docker compose logs
```

View a specific service:

```bash
sudo docker compose logs zabbix-server
```

Follow logs continuously:

```bash
sudo docker compose logs -f
```

## 10. Stop Zabbix Services

To stop the deployment:

```bash
sudo docker compose down
```

This stops and removes the containers but preserves the named database volume.

Avoid using `docker compose down -v` unless you intentionally want to delete the database volume.

## 11. Troubleshooting

### Zabbix web page is unavailable

Check the containers:

```bash
sudo docker compose ps
```

Inspect web service logs:

```bash
sudo docker compose logs zabbix-web
```

### Agent is unavailable

Check agent status:

```bash
sudo docker compose ps zabbix-agent
```

Check communication:

```bash
sudo docker compose exec zabbix-server zabbix_get -s zabbix-agent -p 10050 -k agent.ping
```

### Database connection problems

Check database health:

```bash
sudo docker compose ps zabbix-db
```

Inspect database logs:

```bash
sudo docker compose logs zabbix-db
```
