# Linux-Infra

A hands-on Linux infrastructure and system administration project built on **Ubuntu 26.04.1 LTS** (`x86_64`). It covers server provisioning and security hardening, web application hosting, system monitoring, network and service troubleshooting, shell script automation, architecture documentation, and Docker container deployment.

---

## Repository Structure

```text
Linux-Infra/
├── README.md
├── Requirement_1_Ubuntu_Server/
│   ├── Requirements.md
│   └── Screenshots/
├── Requirement_2_web-app-hosting/
│   ├── Requirement.txt
│   └── Screenshots/
├── Requirement_3_mon&alert/
│   ├── Requirement.md
│   ├── Configuration/
│   │   └── node_exporter.service
│   └── Screenshots/
├── Requirement_4_Troubleshooting/
│   ├── 4-Network-Service-Troubleshooting.md
│   └── Screenshots/
├── Requirement_5_Automation/
│   ├── healthcheck.sh
│   ├── Requirement5_Script.png
│   └── Requirement5_Output.png
├── Requirement_6_Infra-documentation/
│   ├── Architecture_diagram.png
│   └── Documentation.md
└── Requirement_7_Decker-deployment/
    ├── Requriement.md
    └── Screenshots/
```

---

## Implemented Requirements

### 1. Ubuntu Server Setup & Security Hardening
📄 [`Requirement_1_Ubuntu_Server/Requirements.md`](Requirement_1_Ubuntu_Server/Requirements.md)

- **System Preparation:** Updated Ubuntu 26.04.1 LTS packages and installed `openssh-server`, `ufw`, `libpam-pwquality`, and `curl`.
- **User & Privilege Management:** Created `adminuser` (added to the `sudo` group) and `appuser` (non-privileged application account).
- **SSH Key Authentication:** Generated an ED25519 key pair (`id_ed25519_adminuser`) and configured `/home/adminuser/.ssh/authorized_keys` with strict permissions (`700` / `600`).
- **Password Policies:** Enforced complexity rules in `/etc/security/pwquality.conf` (`minlen = 12`, `minclass = 3`, `maxrepeat = 3`, `dictcheck = 1`, `usercheck = 1`) and expiry policies via `chage` (`-m 1 -M 90 -W 7 -I 30`) for both users.
- **SSH Hardening:** Configured `/etc/ssh/sshd_config` with `PermitRootLogin no`, `PasswordAuthentication no`, and `PubkeyAuthentication yes`.
- **Firewall (UFW):** Enabled UFW with default `deny incoming` / `allow outgoing` policies and allowed TCP ports `22` (SSH), `80` (HTTP), and `443` (HTTPS).

---

### 2. Web Application Hosting
📄 [`Requirement_2_web-app-hosting/Requirement.txt`](Requirement_2_web-app-hosting/Requirement.txt)

- **Nginx Installation:** Installed and enabled **Nginx 1.28.3** listening on port `80`.
- **Site Deployment:** Deployed a static `index.html` under `/var/www/assessment-site`.
- **Server Block & Hostname:** Configured `/etc/nginx/sites-available/assessment-site` for `assessment.local` (mapped to `127.0.0.1` in `/etc/hosts`) and disabled the default site.
- **Logging & Validation:** Configured custom access (`/var/log/nginx/assessment_access.log`) and error (`/var/log/nginx/assessment_error.log`) logs, verified `403 Forbidden` error logging using a temporary `chmod 000` `private.html` file, and confirmed `HTTP 200 OK` responses via `http://assessment.local`, `http://localhost`, and `http://10.0.2.15`.

---

### 3. Monitoring & Alerting
📄 [`Requirement_3_mon&alert/Requirement.md`](Requirement_3_mon&alert/Requirement.md) | ⚙️ [`node_exporter.service`](Requirement_3_mon&alert/Configuration/node_exporter.service)

- **Node Exporter Setup:** Installed **Prometheus Node Exporter 1.13.1** at `/usr/local/bin/node_exporter` under a dedicated `node_exporter` system user.
- **Systemd Integration:** Created and enabled `/etc/systemd/system/node_exporter.service`.
- **Metrics & Service Checks:** Verified system metrics at `http://localhost:9100/metrics` (CPU, available memory, filesystem size/availability, network Rx/Tx, and boot time) and confirmed `active` status for `nginx`, `ssh`, and `rsyslog`.

---

### 4. Network & Service Troubleshooting
📄 [`Requirement_4_Troubleshooting/4-Network-Service-Troubleshooting.md`](Requirement_4_Troubleshooting/4-Network-Service-Troubleshooting.md)

- **Incident:** The Apache-hosted website at `http://assessment.local` was unreachable and `apache2` failed to start.
- **Investigation:** Used `systemctl status apache2`, `ss -tulpn | grep :80`, `lsof -i :80`, and `journalctl -u apache2` to inspect sockets and logs.
- **Root Cause:** Port `80` conflict—Nginx was already bound to `0.0.0.0:80` and `[::]:80`, causing Apache to fail with `(98)Address already in use`.
- **Resolution:** Stopped `nginx`, started `apache2` (Apache/2.4.66), verified Apache was listening on port `80`, and confirmed `HTTP/1.1 200 OK` from `http://assessment.local`.

---

### 5. Automation
📜 [`Requirement_5_Automation/healthcheck.sh`](Requirement_5_Automation/healthcheck.sh)

- **Server Health Check Script:** A Bash script that outputs a formatted server health report including:
  - Hostname and system uptime (`uptime -p`)
  - CPU usage, memory usage percentage, and root (`/`) disk usage
  - `nginx` service status (`Running` / `Not Running`)
  - Top 5 memory-consuming processes (`ps aux --sort=-%mem`)

**Usage:**
```bash
chmod +x Requirement_5_Automation/healthcheck.sh
./Requirement_5_Automation/healthcheck.sh
```

---

### 6. Infrastructure Documentation
📄 [`Requirement_6_Infra-documentation/Documentation.md`](Requirement_6_Infra-documentation/Documentation.md) | 🖼️ [`Architecture_diagram.png`](Requirement_6_Infra-documentation/Architecture_diagram.png)

- Consolidated architecture overview, component breakdown, installation and configuration steps, security controls (file permissions, least privilege via `sudo`, port restrictions), monitoring setup, and a diagnostic troubleshooting runbook.

---

### 7. Docker Deployment
📄 [`Requirement_7_Decker-deployment/Requriement.md`](Requirement_7_Decker-deployment/Requriement.md)

- **Docker Setup:** Installed `docker.io` and enabled the `docker` systemd service.
- **Containerized Nginx:** Pulled the official `nginx` image and launched a detached container (`nginx`) mapping host port `8080` to container port `80` (`-p 8080:80`).
- **Verification & Lifecycle:** Verified the welcome page at `http://localhost:8080`, inspected container logs (`docker logs nginx`), and configured the `unless-stopped` restart policy (`docker update --restart unless-stopped nginx`).

---

## Services & Ports Summary

| Service / Component | Port | Purpose |
| :--- | :--- | :--- |
| **SSH (`sshd`)** | `22/tcp` | Key-based remote administration |
| **Web Server (`nginx` / `apache2`)** | `80/tcp` | HTTP hosting for `assessment.local` |
| **HTTPS (UFW Rule)** | `443/tcp` | Allowed in firewall for TLS traffic |
| **Docker Nginx Container** | `8080/tcp -> 80/tcp` | Containerized Nginx web server |
| **Prometheus Node Exporter** | `9100/tcp` | System metrics endpoint (`/metrics`) |
