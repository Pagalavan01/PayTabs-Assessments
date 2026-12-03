# Requirement 4 – Network & Service Troubleshooting

## 1. Problem Statement

The business reported that the hosted website was not accessible.

The website was hosted on an Ubuntu server using Apache HTTP Server and configured with the local domain `assessment.local`.

During investigation, Apache was found to be unable to start because another web server, Nginx, was already occupying HTTP port 80.

**Objective:** Identify the service failure, investigate the underlying cause, resolve the issue, and verify website accessibility.

## 2. Investigation Performed

The following commands were executed to investigate the issue.

### 2.1 Check Apache Service Status

Command:

```bash

sudo systemctl status apache2

```

Result:

Apache was initially unable to start and reported a failed service state.

### 2.2 Identify the Process Using Port 80

Command:

```bash

sudo ss -tulpn | grep :80

```

Result:

The output showed that multiple Nginx processes were listening on port 80.

Additional verification:

```bash

sudo lsof -i :80

```

Result:

Confirmed that Nginx was occupying both IPv4 and IPv6 HTTP listening sockets.

### 2.3 Verify Nginx Service Status

Command:

```bash

sudo systemctl status nginx

```

Result:

Nginx was found to be active and running.

The service was also enabled to start automatically during system boot.

### 2.4 Investigate Apache Error Logs

Command:

```bash

sudo journalctl -u apache2 -n 30 --no-pager

```

Result:

The logs revealed the following errors:

```text

(98)Address already in use:

AH00072: make_sock: could not bind to address [::]:80

(98)Address already in use:

AH00072: make_sock: could not bind to address 0.0.0.0:80

no listening sockets available, shutting down

```

These messages confirmed that Apache could not bind to port 80 because another process was already using it.

## 3. Root Cause

The root cause was a port conflict between Nginx and Apache.

Both web servers were configured to use HTTP port 80.

Nginx was already running and listening on the port. When Apache attempted to start, it could not acquire the required listening socket.

As a result, Apache failed to start, preventing the intended Apache-hosted website from being served.

## 4. Resolution

The issue was resolved by stopping Nginx and allowing Apache to use port 80.

### Step 1: Stop Nginx

```bash

sudo systemctl stop nginx

```

### Step 2: Start Apache

```bash

sudo systemctl start apache2

```

### Step 3: Verify Apache Service

```bash

sudo systemctl status apache2

```

Result: Apache successfully started and displayed `active (running)`.

### Step 4: Verify Listening Port

```bash

sudo ss -tulpn | grep :80

```

Result: Apache processes were successfully listening on port 80.

### Step 5: Verify Website Accessibility

```bash

curl -I http://assessment.local

```

Result:

```text

HTTP/1.1 200 OK

Server: Apache/2.4.66 (Ubuntu)

Content-Type: text/html

```

The HTTP 200 response confirmed that the website was responding successfully.

## 5. Conclusion

The network and service troubleshooting exercise successfully identified and resolved a web server port conflict.

The investigation involved Linux service management, network socket inspection, process identification, and system log analysis.

After stopping Nginx and restarting Apache, the web server returned to an operational state and the hosted website became accessible.

**Final Status:** Successfully Resolved.

