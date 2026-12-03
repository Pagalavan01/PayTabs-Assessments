# Requirement 6 – Infrastructure Documentation

## 1. Project Overview

This project demonstrates the deployment, configuration, security, and monitoring of a Linux-based infrastructure using Ubuntu Server.

The environment includes a web server, static website hosting, Linux security configurations, Node Exporter for system monitoring, and a health-check script for service availability.

### Objectives

- Configure a Linux-based web hosting environment.

- Deploy and serve a website using a web server.

- Implement basic security controls.

- Monitor system resources using Node Exporter.

- Perform service health checks.

- Document installation, configuration, and troubleshooting procedures.

---

## 2. Architecture Components

| Component           | Description                                      |

|---------------------|--------------------------------------------------|

| Users               | Access the hosted website through a browser.     |

| Internet            | Provides network connectivity to the server.     |

| Web Server          | Handles HTTP requests and serves website content.|

| Ubuntu Server       | Hosts the web server and monitoring services.    |

| Node Exporter       | Collects and exposes system performance metrics. |

| Health Check Script | Checks the availability of configured services.  |

---

## 3. Installation Steps

### 3.1 Ubuntu Server Setup

Ubuntu Linux was used as the operating system for the infrastructure environment.

Update the package repository:

```bash

sudo apt update

sudo apt upgrade -y

```

### 3.2 Web Server Installation

Apache HTTP Server was installed and configured during the web hosting setup.

Installation:

```bash

sudo apt install apache2 -y

```

Check the service:

```bash

sudo systemctl status apache2

```

Enable the service at system startup:

```bash

sudo systemctl enable apache2

```

*Note: Verify whether Apache or Nginx is the active web server before final submission.*

### 3.3 Website Directory Setup

A dedicated directory was created for hosting the assessment website.

```bash

sudo mkdir -p /var/www/assessment-site

```

Website files were placed inside the directory.

Example:

```text

/var/www/assessment-site/

    |

    |--- index.html

    |--- private.html

```

### 3.4 Node Exporter Installation

Node Exporter was configured to collect Linux system metrics.

The monitoring service runs through systemd.

Check its status:

```bash

sudo systemctl status node_exporter

```

Check the metrics endpoint:

```bash

curl http://localhost:9100/metrics

```

### 3.5 Health Check Script

A shell script was configured to check the availability of infrastructure services.

The script can be executed using:

```bash

./healthcheck.sh

```

It helps identify whether the configured services are running.

---

## 4. Configuration Details

### 4.1 Web Server Configuration

The web server was configured to host the assessment website.

Website document root:

```text

/var/www/assessment-site/

```

The web server handles incoming HTTP requests and serves the website files.

Configuration and service management commands:

```bash

sudo systemctl start apache2

sudo systemctl restart apache2

sudo systemctl status apache2

```

### 4.2 Website Access Configuration

A local hostname was configured for accessing the assessment website.

Example:

```text

http://assessment.local

```

The local hostname was mapped to the server using the hosts configuration file where required.

### 4.3 Node Exporter Configuration

Node Exporter exposes system metrics through:

```text

http://localhost:9100/metrics

```

The service is managed using systemd.

Service configuration file:

```text

/etc/systemd/system/node_exporter.service

```

The monitoring service provides information about:

- CPU utilization

- Memory usage

- Filesystem statistics

- Network statistics

- System performance

### 4.4 Health Check Configuration

The health-check script checks the operational status of configured services.

It provides basic visibility into service availability and helps identify service failures.

---

## 5. Security Controls

The following security measures were implemented as part of the infrastructure setup.

### 5.1 File Permissions

Linux file permissions were configured to restrict unauthorized access to sensitive website files.

A private test file was created:

```bash

sudo touch /var/www/assessment-site/private.html

```

Its permissions were restricted:

```bash

sudo chmod 000 /var/www/assessment-site/private.html

```

This removes read, write, and execute permissions for all users at the filesystem level.

### 5.2 Service Management

System services were managed through systemd to control service startup, shutdown, and operational status.

### 5.3 Network Security

Network access should be restricted to only the required services and ports.

| Port | Service | Purpose |

|---|---|---|

| 22 | SSH | Remote administration, if enabled |

| 80 | HTTP | Website access |

| 9100 | Node Exporter | System metrics |

Node Exporter should not be exposed publicly without appropriate access restrictions.

### 5.4 Principle of Least Privilege

Administrative commands were executed using `sudo` instead of running routine operations with unrestricted root privileges.

---

## 6. Monitoring Setup

Node Exporter was used to expose Linux system metrics.

### Monitoring Endpoint

```text

http://localhost:9100/metrics

```

### Monitoring Information

| Metric Category | Description 		       |

|-----------------|------------------------------------|

| CPU     	  | Processor activity and utilization |

| Memory  	  | Available and used memory          |

| Disk    	  | Filesystem capacity and usage      |

| Network 	  | Network traffic and statistics     |

| System   	  | General system-level information   |

### Service Monitoring

The following command checks the Node Exporter service:

```bash

sudo systemctl status node_exporter

```

The health-check script provides an additional way to check the availability of configured services.

---

## 7. Troubleshooting Notes

The following commands can be used to identify and resolve common infrastructure problems.

| Problem | Diagnostic Command | Possible Solution |

|---|---|---|

| Web server is not running | `sudo systemctl status apache2` | Start or restart the web server. |

| Website is inaccessible | `curl -I http://assessment.local` | Check hostname mapping and web server configuration. |

| Port 80 is occupied | `sudo ss -tulpn \| grep :80` | Identify and resolve the service conflict. |

| Node Exporter is not running | `sudo systemctl status node_exporter` | Restart the monitoring service. |

| Metrics endpoint is inaccessible | `curl http://localhost:9100/metrics` | Verify service status and port configuration. |

| Permission denied | `ls -l /var/www/assessment-site/` | Review file and directory permissions. |

| Apache configuration error | `sudo apache2ctl configtest` | Correct configuration errors and restart Apache. |

### Log Inspection

Apache logs:

```bash

sudo journalctl -u apache2 -n 30 --no-pager

```

Node Exporter logs:

```bash

sudo journalctl -u node_exporter -n 30 --no-pager

```

These logs help identify service failures and configuration-related issues.

---

## 8. Conclusion

The infrastructure environment was successfully configured to demonstrate Linux system administration, web hosting, security implementation, and basic system monitoring.

The project demonstrates practical experience in:

- Linux server administration.

- Web server installation and configuration.

- Website hosting and access management.

- File permissions and security controls.

- System monitoring using Node Exporter.

- Service health checks and troubleshooting.

This infrastructure provides a foundation for understanding and managing a small production-like Linux server environment.

