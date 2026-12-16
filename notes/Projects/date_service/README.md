# Lab 02: Custom systemd Service and Timer

## Objective

Set up a recurring task in Linux using `systemd` (instead of `cron`). The goal is to have a service that executes a script to save the current date and time to a log file every minute, running under a dedicated unprivileged user and applying security hardening rules.

---

## Architecture and Files

We will use two unit files inside `/etc/systemd/system/`:

1. **`date.service`**: Defines what task runs, which user runs it, and its security restrictions.
2. **`date.timer`**: The timer that tells systemd to trigger `date.service` every minute.

---

## Step-by-Step Implementation

### 1. The Bash Script

First, we create the script that will fetch the date and append it to the log:

```bash
sudo nano /usr/local/bin/date.sh

```

Content of `/usr/local/bin/date.sh`:

```bash
#!/usr/bin/env bash
set -euo pipefail

printf '%s\n' "$(date '+%Y-%m-%d %H:%M:%S %Z')" >> /var/log/date-service/date.log

```

Give it execution permissions (owner read/write/execute, others read/execute):

```bash
sudo chmod 755 /usr/local/bin/date.sh

```

### 2. System User and Log File

For security reasons, we don't want this running as `root`. We create a system user without a home directory and with a disabled shell:

```bash
sudo useradd --system --no-create-home --shell /usr/sbin/nologin date

```

Create an empty log file and assign ownership to the `date` user:

```bash
sudo touch /var/log/date-service/date.log
sudo chown date:date /var/log/date-service/date.log
sudo chmod 0640 /var/log/date-service/date.log

```

### 3. Create the Service (``date.service``)

Create the service unit file:

```bash
sudo nano /etc/systemd/system/date.service

```

```ini
[Unit]
Description=Write current date to log
Documentation=man:systemd.service(5)

[Service]
Type=oneshot

User=date
Group=date

ExecStart=/usr/local/bin/date.sh

StandardOutput=journal
StandardError=journal

# Hardening / Security
NoNewPrivileges=true
PrivateDevices=true
ProtectSystem=strict
ProtectHome=true
ProtectKernelTunables=true
ProtectKernelModules=true
ProtectControlGroups=true
ProtectKernelLogs=true
ProtectHostname=true
RestrictSUIDSGID=true
RestrictRealtime=true
LockPersonality=true
SystemCallArchitectures=native
CapabilityBoundingSet=
UMask=0027

# Allow write access only to the log path (since ProtectSystem=strict locks down the disk)
ReadWritePaths=/var/log/date-service/date.log

```

> **Note:** We use `Type=oneshot` because the script runs, writes to the file, and exits immediately.

### 4. Create the Timer (`date.timer`)

Create the timer that replaces traditional cron:

```bash
sudo nano /etc/systemd/system/date.timer

```

```ini
[Unit]
Description=Run date service every minute

[Timer]
OnCalendar=*-*-* *:*:00
Persistent=true
Unit=date.service

[Install]
WantedBy=timers.target

```

---

## Validation and Launch

1. **Check syntax** before activating anything:
```bash
sudo systemd-analyze verify /etc/systemd/system/date.*

```


2. **Reload systemd** so it recognizes the new unit files:
```bash
sudo systemctl daemon-reload

```


3. **Enable and start the timer**:
```bash
sudo systemctl enable --now date.timer

```



---

## Verification and Testing

* **Check the timer status:**
```bash
systemctl status date.timer
systemctl list-timers date.timer

```


* **Test manual execution of the service:**
```bash
sudo systemctl start date.service

```


* **Check if it's writing to the log file:**
```bash
tail -f /var/log/date-service/date.log

```


* **Review systemd journal logs:**
```bash
sudo journalctl -u date.service -n 20

```



---

## Common Errors I Ran Into

* **Error `Exit status 203/EXEC`:** Happens if you mess up the path in `ExecStart` or forget to make the script executable (`chmod +x` / `chmod 755`).
* **Permission denied on `/var/log/date-service/date.log`:** When `ProtectSystem=strict` is enabled, systemd blocks disk writes globally. You must make sure to include the `ReadWritePaths=/var/log/date-service/date.log` directive in the `[Service]` section.
* **Service shows as `inactive (dead)`:** For `oneshot` services, this is **completely normal**. The process finishes its job in a split second and dies. What matters is that the `.timer` remains active.
