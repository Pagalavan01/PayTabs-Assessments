# Requirement 3 – Monitoring & Alerting

## 1. Objective

To install and configure Prometheus Node Exporter on an Ubuntu Linux server to collect system-level performance metrics and verify the operational status of selected systemd services.

## 2. Environment

| Component             | Details                                                        |

| --------------------- | -------------------------------------------------------------- |

| Operating System      | Ubuntu 26.04.1 LTS                                             |

| Architecture          | x86_64                                                         |

| Monitoring Tool       | Prometheus Node Exporter                                       |

| Node Exporter Version | 1.13.1                                                         |

| Metrics Endpoint      | [http://localhost:9100/metrics](http://localhost:9100/metrics) |

| Service Manager       | systemd                                                        |

## 3. Implementation

### 3.1 Node Exporter Installation

Created a dedicated Linux system user named `node_exporter` to run the monitoring service securely.

Downloaded and extracted the official Node Exporter Linux AMD64 release.

Installed the executable at:

`/usr/local/bin/node_exporter`

Verified the installation using:

```bash

node_exporter --version

```

### 3.2 systemd Service Configuration

Created a systemd service configuration file at:

`/etc/systemd/system/node_exporter.service`

Configuration:

```ini

[Unit]

Description=Prometheus Node Exporter

Wants=network-online.target

After=network-online.target

[Service]

User=node_exporter

Group=node_exporter

Type=simple

ExecStart=/usr/local/bin/node_exporter

[Install]

WantedBy=multi-user.target

```

Reloaded the systemd daemon, enabled the service at boot, and started Node Exporter.

Commands used:

```bash

sudo systemctl daemon-reload

sudo systemctl enable node_exporter

sudo systemctl start node_exporter

sudo systemctl status node_exporter

```

Verified that the service was running successfully.

### 3.3 System Metrics Monitoring

Node Exporter exposes system-level metrics through its HTTP endpoint:

`http://localhost:9100/metrics`

The following metrics were verified:

| Monitoring Category     | Metric                                                                  |

| ----------------------- | ----------------------------------------------------------------------- |

| CPU Usage               | `node_cpu_seconds_total`                                                |

| Memory Usage            | `node_memory_MemAvailable_bytes`                                        |

| Disk Usage              | `node_filesystem_size_bytes`                                            |

| Disk Space Availability | `node_filesystem_avail_bytes`                                           |

| Network Utilization     | `node_network_receive_bytes_total`, `node_network_transmit_bytes_total` |

| Server Uptime           | `node_boot_time_seconds`                                                |

Verified the exported metrics using curl and confirmed that the required metric data was available.

### 3.4 Systemd Services Monitoring

Verified the operational status of the following services:

```bash

systemctl is-active nginx ssh rsyslog

```

Verification results:

| Service | Status |

| ------- | ------ |

| nginx   | Active |

| ssh     | Active |

| rsyslog | Active |

All three services were confirmed to be running.

## 4. Deliverables

The following items are included in the project repository:

- Node Exporter systemd configuration file.

- Screenshots demonstrating successful installation and service execution.

- Screenshots of exported system metrics.

- Screenshots demonstrating the status of monitored system services.

## 5. Bonus Requirements

Prometheus server installation, Grafana integration, and dashboard creation were not implemented because the assessment identifies them as optional bonus requirements.

## 6. Conclusion

Successfully installed and configured Prometheus Node Exporter on Ubuntu Linux.

Verified the collection and exposure of CPU, memory, disk, filesystem availability, network, and server boot-time metrics.

Additionally, verified the operational status of nginx, ssh, and rsyslog services.

The mandatory monitoring requirements were successfully completed.

