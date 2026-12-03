# PayTabs Technical Assessments

This repository contains three technical assessment projects covering full-stack banking application development, Go-based payment transaction processing, and Linux infrastructure administration.

---

## Assessments Overview

| Assessment | Folder | Description | Tech Stack |
| :--- | :--- | :--- | :--- |
| **1. Banking POC** | [`Assessment-1_POC/`](./Assessment-1_POC/README.md) | Full-stack banking proof-of-concept with a Customer Self-Service Portal and Super Admin Operations Dashboard. | Java 21, Spring Boot 3.3.5, Spring Security (JWT), H2, React 18, Vite 6 |
| **2. Transaction Processing Engine** | [`Assessment-2_TPE/`](./Assessment-2_TPE/README.md) | Thread-safe Go payment switch authorization engine with in-memory storage, SHA-256 PIN verification, and IST transaction logging. | Go (`1.27.4`), `net/http` (stdlib only, zero third-party deps) |
| **3. Linux Infrastructure** | [`Assessment-3_Linux-Infra/`](./Assessment-3_Linux-Infra/README.md) | Hands-on Linux system administration covering hardening, web hosting, monitoring, troubleshooting, automation, docs, and Docker. | Ubuntu 26.04.1 LTS, Nginx, Apache, Prometheus Node Exporter, Bash, Docker |

---

## Repository Structure

```text
PayTabs/
├── README.md
├── Assessment-1_POC/            # Spring Boot + React Banking POC
│   ├── README.md
│   ├── banking-system/
│   └── docs/
├── Assessment-2_TPE/            # Go Transaction Processing Engine
│   ├── README.md
│   └── Docs/
└── Assessment-3_Linux-Infra/    # Ubuntu Server & Infrastructure Tasks
    ├── README.md
    ├── Requirement_1_Ubuntu_Server/
    ├── Requirement_2_web-app-hosting/
    ├── Requirement_3_mon&alert/
    ├── Requirement_4_Troubleshooting/
    ├── Requirement_5_Automation/
    ├── Requirement_6_Infra-documentation/
    └── Requirement_7_Decker-deployment/
```

---

## 1. Assessment-1_POC — PayTabs Banking POC

📄 **Full Details:** [`Assessment-1_POC/README.md`](./Assessment-1_POC/README.md)

### Highlights
- **Dual-System Separation:** Separates a **Transaction Gateway (System 1)** for card format/range routing (16-digit cards starting with `4`) from a **Banking Core (System 2)** for PIN authentication, row-locked balance updates, and transaction auditing.
- **Role-Isolated Portals:**
  - **Customers (`ROLE_CUSTOMER`):** View balance, top up INR, perform PIN-verified INR withdrawals, and view transaction history.
  - **Super Admins (`ROLE_ADMIN`):** Monitor system-wide transactions with filtering, pagination, and decline reason auditing.
- **Security:** Stateless JWT authentication (`POST /auth/login`), AES-256-GCM card encryption at rest with masked responses (`**** **** **** 1234`), and constant-time SHA-256 PIN verification.
- **Currency & Formatting:** All monetary amounts displayed in Indian Rupees (`₹` / INR).

### Prerequisites
- Java JDK 21, Apache Maven 3.9+, Node.js 18+, npm

### Quick Start
Run from `Assessment-1_POC/`:

```powershell
cd Assessment-1_POC

# 1. Start the Spring Boot backend (http://localhost:8080, H2 console at /h2-console)
# Optional: $env:JWT_SECRET = "your-development-secret-key-at-least-32-chars"
mvn -f banking-system\backend\pom.xml spring-boot:run

# 2. In a separate terminal, start the React frontend (http://localhost:5173)
npm --prefix banking-system\frontend install
npm --prefix banking-system\frontend run dev
```

### Tests
```powershell
mvn -f Assessment-1_POC\banking-system\backend\pom.xml test
npm --prefix Assessment-1_POC\banking-system\frontend run build
```

### Documentation
- [Architecture Guide](./Assessment-1_POC/docs/ARCHITECTURE.md)
- [API Documentation](./Assessment-1_POC/docs/API_DOCUMENTATION.md)
- [Testing Documentation](./Assessment-1_POC/docs/TESTING.md)

---

## 2. Assessment-2_TPE — Transaction Processing Engine

📄 **Full Details:** [`Assessment-2_TPE/README.md`](./Assessment-2_TPE/README.md)

### Highlights
- **Endpoints:**
  - `GET /health` — Service readiness check.
  - `POST /api/transaction` — Authorizes `withdraw` and `topup` operations with card existence, `ACTIVE`/`BLOCKED` status, constant-time SHA-256 PIN verification, positive `int64` validation, balance sufficiency, and `int64` overflow protection.
  - `GET /api/card/balance/{cardNumber}` — Returns current `INR` balance without exposing `PINHash` or cardholder details.
  - `GET /api/card/transactions/{cardNumber}` — Returns logged transactions in reverse chronological order.
- **Concurrency & Logging:** Uses a single `sync.RWMutex`-guarded `MemoryStore` for atomic balance and history updates, `crypto/rand` for `TXN-*` IDs, and `Asia/Kolkata` (`+05:30`) RFC3339 timestamps for both `SUCCESS` and `FAILED` attempts.

### Prerequisites
- Go `1.27.4` or later, `curl` or Postman

### Quick Start & Tests
Run from `Assessment-2_TPE/`:

```bash
cd Assessment-2_TPE

# Build and run the HTTP server (port 8080)
go build ./...
go run .

# Verify health
curl -i http://localhost:8080/health

# Run static analysis and tests
go vet ./...
go test -v ./...
```

### Documentation
- [Architecture](./Assessment-2_TPE/Docs/ARCHITECTURE.md)
- [API Documentation](./Assessment-2_TPE/Docs/API_DOCUMENTATION.md)
- [Testing Guide](./Assessment-2_TPE/Docs/TESTING.md)
- [Postman Collection](./Assessment-2_TPE/Docs/TPE.postman_collection.json)

---

## 3. Assessment-3_Linux-Infra — Linux Infrastructure

📄 **Full Details:** [`Assessment-3_Linux-Infra/README.md`](./Assessment-3_Linux-Infra/README.md)

### Highlights
Built on **Ubuntu 26.04.1 LTS (`x86_64`)**, covering seven infrastructure requirements:
1. **Ubuntu Server Setup & Security Hardening** ([`Requirements.md`](./Assessment-3_Linux-Infra/Requirement_1_Ubuntu_Server/Requirements.md)): User/privilege management (`adminuser`, `appuser`), ED25519 SSH key auth, password complexity & expiry (`pwquality.conf`, `chage`), SSH hardening (`PermitRootLogin no`, `PasswordAuthentication no`), and UFW firewall rules (`22`, `80`, `443`).
2. **Web Application Hosting** ([`Requirement.txt`](./Assessment-3_Linux-Infra/Requirement_2_web-app-hosting/Requirement.txt)): Nginx 1.28.3 server block for `assessment.local` on port `80` with custom access/error logs and `403`/`200` verification.
3. **Monitoring & Alerting** ([`Requirement.md`](./Assessment-3_Linux-Infra/Requirement_3_mon&alert/Requirement.md)): Prometheus Node Exporter 1.13.1 systemd service exposing metrics on port `9100` (`/metrics`).
4. **Network & Service Troubleshooting** ([`4-Network-Service-Troubleshooting.md`](./Assessment-3_Linux-Infra/Requirement_4_Troubleshooting/4-Network-Service-Troubleshooting.md)): Diagnosed and resolved an Apache port `80` conflict with Nginx using `systemctl`, `ss`, `lsof`, and `journalctl`.
5. **Automation** ([`healthcheck.sh`](./Assessment-3_Linux-Infra/Requirement_5_Automation/healthcheck.sh)): Bash script reporting hostname, uptime, CPU/memory/root disk usage, `nginx` status, and top 5 memory-consuming processes.
6. **Infrastructure Documentation** ([`Documentation.md`](./Assessment-3_Linux-Infra/Requirement_6_Infra-documentation/Documentation.md)): Consolidated architecture diagram, configuration steps, security controls, and troubleshooting runbook.
7. **Docker Deployment** ([`Requriement.md`](./Assessment-3_Linux-Infra/Requirement_7_Decker-deployment/Requriement.md)): Containerized Nginx (`-p 8080:80`) with `unless-stopped` restart policy and log verification.
