# Requirement 1 – Ubuntu Server Setup

## 1. Objective

To prepare and secure an Ubuntu server by implementing user management, administrative privileges, SSH key-based authentication, password policies, SSH security hardening, and firewall configuration.

**Operating System:** Ubuntu 26.04.1 LTS

## 2. Implementation and Commands Executed

### Step 1 – Prepare the Ubuntu Server

Updated the Ubuntu package repositories, upgraded existing packages, and installed the required utilities.

```bash

sudo apt update

sudo apt upgrade -y

sudo apt install -y openssh-server ufw libpam-pwquality curl

sudo systemctl enable --now ssh

sudo systemctl status ssh

```

**Validation:**

- Ubuntu 26.04.1 LTS successfully installed and running.

- SSH service enabled and active.

- Required packages installed.

### Step 2 – User Management

Created two separate users for administrative and application purposes.

```bash

sudo adduser adminuser

sudo adduser appuser

```

Verified the user accounts:

```bash

id adminuser

id appuser

```

**Validation:**

- `adminuser` created successfully.

- `appuser` created successfully.

- Both users have separate user IDs and home directories.

### Step 3 – Sudo Configuration

Granted administrative privileges to `adminuser`.

```bash

sudo usermod -aG sudo adminuser

groups adminuser

```

Tested administrative privileges:

```bash

su - adminuser

sudo whoami

```

Expected output:

```text

root

```

**Validation:**

- `adminuser` successfully added to the sudo group.

- Administrative commands execute successfully.

- `appuser` does not have sudo privileges.

### Step 4 – SSH Key-Based Authentication

Generated an ED25519 SSH key pair for secure authentication.

```bash

ssh-keygen -t ed25519 -f ~/.ssh/id_ed25519_adminuser

```

Created the SSH directory and configured the authorized public key for `adminuser`.

```bash

sudo mkdir -p /home/adminuser/.ssh

sudo cp ~/.ssh/id_ed25519_adminuser.pub /home/adminuser/.ssh/authorized_keys

sudo chown adminuser:adminuser /home/adminuser/.ssh/authorized_keys

sudo chmod 700 /home/adminuser/.ssh

sudo chmod 600 /home/adminuser/.ssh/authorized_keys

```

Tested SSH authentication:

```bash

ssh -o IdentityAgent=none -o IdentitiesOnly=yes -i ~/.ssh/id_ed25519_adminuser adminuser@localhost

```

**Validation:**

- ED25519 SSH key pair generated.

- Public key installed in `adminuser`'s authorized keys.

- SSH directory and file permissions configured.

- Successful key-based login verified.

- `whoami` returned `adminuser`.

### Step 5 – Password Policy Configuration

Installed and configured the PAM password quality module.

```bash

sudo apt install libpam-pwquality -y

sudo nano /etc/security/pwquality.conf

```

Configured the following password complexity rules:

```ini

minlen = 12

minclass = 3

maxrepeat = 3

dictcheck = 1

usercheck = 1

```

Verified PAM integration:

```bash

grep -n 'pam_pwquality.so' /etc/pam.d/common-password

```

Output:

```text

25:password requisite pam_pwquality.so retry=3

```

Configured password expiry policies for both users:

```bash

sudo chage -m 1 -M 90 -W 7 -I 30 adminuser

sudo chage -m 1 -M 90 -W 7 -I 30 appuser

```

Verified the configurations:

```bash

sudo chage -l adminuser

sudo chage -l appuser

```

**Validation:**

- Minimum password length: 12 characters.

- Minimum character classes: 3.

- Maximum consecutive repeated characters: 3.

- Dictionary checking enabled.

- Username checking enabled.

- PAM password quality module integrated.

- Minimum password age: 1 day.

- Maximum password age: 90 days.

- Password expiry warning: 7 days.

- Password inactivity period: 30 days.

### Step 6 – SSH Security Hardening

Created a backup of the SSH configuration.

```bash

sudo cp /etc/ssh/sshd_config /etc/ssh/sshd_config.backup

```

Edited the SSH configuration:

```bash

sudo nano /etc/ssh/sshd_config

```

Applied the following security settings:

```ini

PermitRootLogin no

PubkeyAuthentication yes

PasswordAuthentication no

```

Validated the configuration:

```bash

sudo sshd -t

```

Restarted SSH:

```bash

sudo systemctl restart ssh

```

Verified the effective SSH settings:

```bash

sudo sshd -T | grep permitrootlogin

sudo sshd -T | grep passwordauthentication

sudo sshd -T | grep pubkeyauthentication

```

**Validation:**

```text

permitrootlogin no

passwordauthentication no

pubkeyauthentication yes

```

Performed another SSH login test:

```bash

ssh adminuser@localhost

whoami

```

Output:

```text

adminuser

```

SSH key-based authentication continued to work after password authentication was disabled.

### Step 7 – Firewall Configuration

Checked the initial firewall status:

```bash

sudo ufw status verbose

```

The firewall was initially inactive.

Configured the default firewall policies:

```bash

sudo ufw default deny incoming

sudo ufw default allow outgoing

```

Allowed the required incoming ports:

```bash

sudo ufw allow 22/tcp

sudo ufw allow 80/tcp

sudo ufw allow 443/tcp

```

Enabled the firewall:

```bash

sudo ufw enable

```

Verified the final firewall configuration:

```bash

sudo ufw status verbose

```

**Validation:**

- UFW successfully enabled.

- Default incoming traffic policy: DENY.

- Default outgoing traffic policy: ALLOW.

- TCP port 22 allowed for SSH.

- TCP port 80 allowed for HTTP.

- TCP port 443 allowed for HTTPS.

- Corresponding IPv4 and IPv6 firewall rules created.

- Firewall enabled on system startup.

## 3. Final Validation Results

| Requirement                           |Validation Result |

|---------------------------------------|------------------|

| Ubuntu server preparation 		| Successful 	   |

| User creation              		| Successful 	   |

| Sudo configuration        		| Successful 	   |

| SSH key generation and authentication | Successful 	   |

| Password complexity configuration     | Successful 	   |

| Password expiry configuration         | Successful 	   |

| SSH security hardening                | Successful 	   |

| UFW firewall configuration            | Successful 	   |

## 4. Conclusion

Successfully prepared and secured the Ubuntu server by implementing all seven requirements.

Two separate user accounts were created with appropriate privileges. SSH key-based authentication was configured and tested. Password complexity and expiry policies were applied through PAM and `chage`. SSH security was hardened by disabling direct root login and password-based authentication. Finally, UFW was enabled with the required incoming ports (22, 80, and 443) and default incoming traffic denial.

All seven implementation steps were completed, and the corresponding configuration and validation commands produced the expected results.

