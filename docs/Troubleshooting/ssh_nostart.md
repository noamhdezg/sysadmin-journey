# Troubleshooting Document — SSH Service Failure

## Incident Report
**TS:** Service Fails to Start — OpenSSH / sshd

| Field | Details |
| :--- | :--- |
| **Affected Service** | SSH / OpenSSH |
| **Systemd Service** | `ssh.service` |
| **Operating System** | Linux |
| **Affected File** | `/etc/ssh/sshd_config` |
| **Diagnostic Tools** | `systemctl`, `journalctl`, `sshd` |
| **Incident Type** | Configuration Error |
| **Objective** | Restore and recover the SSH service |

---

## 1. Objective of the Lab
Learn how to diagnose, reproduce, and resolve a service startup failure on Linux using Systemd and OpenSSH.

The workflow followed four structured stages:
1. **STATUS:** Check the operational state of the service.
2. **JOURNALCTL:** Analyze system logs and event logs.
3. **CONFIGURATION TEST:** Validate syntax and directives in `sshd_config`.
4. **RESOLUTION:** Restore settings and recover service availability.

---

## 2. Phase 1 — Initial Diagnosis

First, we check the current status of the service:

```bash
sudo systemctl status ssh

```

**Baseline output observed:**

```text
Active: failed (Result: exit-code)

```

> **Interpretation:**
> Systemd detects that the main process of the service terminated with an error code.

Next, we inspect the recent logs:

```bash
sudo journalctl -u ssh -n 20

```

We also inspect detailed contextual execution logs:

```bash
sudo journalctl -xeu ssh

```

> **Key Takeaway:** A service in a `failed` state does not reveal the root cause by itself. It is mandatory to investigate the system logs.

---

## 3. Phase 2 — Controlled Fault Reproduction

### 3.1. Backup Creation

Before modifying any configuration file, we create a backup:

```bash
sudo cp /etc/ssh/sshd_config /etc/ssh/sshd_config.bak

```

Verify backup file existence and permissions:

```bash
ls -l /etc/ssh/sshd_config.bak

```

### 3.2. Injecting the Error

Open the configuration file in a text editor:

```bash
sudo nano /etc/ssh/sshd_config

```

Intentionally insert an invalid configuration directive:

```text
Directive_Invent yes

```

Save changes and exit the editor.

### 3.3. Configuration Validation

Validate the configuration file syntax:

```bash
sudo sshd -t

```

**Expected error message:**

```text
/etc/ssh/sshd_config: line 132: 
Bad configuration option: Directive_Invent

```

> **Interpretation:**
> OpenSSH detected an unknown directive on line 132 of the configuration file and aborted validation.

### 3.4. Verification via Systemd

Attempt to restart the service:

```bash
sudo systemctl restart ssh

```

Check service status and logs:

```bash
sudo systemctl status ssh
sudo journalctl -xeu ssh

```

> **Key Takeaway:** OpenSSH rejects invalid configuration directives, causing Systemd to flag a service startup failure.

---

## 4. Phase 3 — Incident Resolution

### 4.1. Restoring original configuration

Restore the valid backup file:

```bash
sudo cp /etc/ssh/sshd_config.bak /etc/ssh/sshd_config

```

### 4.2. Secondary Issue Identification

Re-run configuration validation:

```bash
sudo sshd -t

```

**Secondary error encountered:**

```text
Missing privilege separation directory: /run/sshd

```

> **Interpretation:**
> OpenSSH requires the `/run/sshd` privilege separation directory, which was missing in this system environment.

Inspect directory state:

```bash
ls -ld /run/sshd
ls -ld /run

```

Create the required runtime directory with standard secure permissions:

```bash
sudo install -d -m 0755 -o root -g root /run/sshd

```

### 4.3. Final Validation

Validate configuration syntax again:

```bash
sudo sshd -t
echo $?

```

**Output:**

```text
0

```

> **Interpretation:**
> A return code of `0` confirms successful syntax validation. Note that `sshd -t` outputs nothing on success; verifying `$?` is required.

### 4.4. Service Recovery

Restart the SSH service:

```bash
sudo systemctl restart ssh

```

Verify service execution state:

```bash
sudo systemctl status ssh

```

**Expected target state:**

```text
Active: active (running)

```

---

## 5. Incident Post-Mortem

| Stage | Details |
| --- | --- |
| **Symptom** | The SSH service failed to start; Systemd reported `failed (Result: exit-code)`. |
| **Hypothesis** | Misconfiguration syntax, invalid permissions, port conflicts, or missing directory dependencies. |
| **Diagnostics** | Executed `systemctl status ssh`, `journalctl -xeu ssh`, and `sshd -t`. |
| **Root Cause** | An invalid directive (`DirectivaInventada`) was introduced. Subsequently, missing privilege directory `/run/sshd` blocked startup. |
| **Remediation** | Restored `sshd_config` from backup, created `/run/sshd` with permissions `0755 root:root`, and re-validated syntax. |

---

## 6. Technical Glossary & Key Error Analysis

### Error Message Analysis

```text
sshd: /etc/ssh/sshd_config line 132: Bad configuration option: DirectivaInventada

```

**Technical Explanation:**

> "This error occurs when an invalid directive is added to the SSH server configuration file. OpenSSH does not recognize this option, so the configuration validation fails and the SSH service cannot start correctly."

---

## 7. Command Reference Cheat Sheet

| Objective | Command |
| --- | --- |
| **Check service status** | `systemctl status ssh` |
| **View recent logs (last 20 entries)** | `journalctl -u ssh -n 20` |
| **View detailed execution logs** | `journalctl -xeu ssh` |
| **Validate SSH config syntax** | `sshd -t` |
| **Check previous command exit code** | `echo $?` |
| **Create file backup** | `cp <file> <file>.bak` |
| **Restore file backup** | `cp <file>.bak <file>` |
| **Restart service** | `systemctl restart ssh` |
| **Create directory with permissions** | `install -d -m 0755 -o root -g root /run/sshd` |

---

## 8. Key Takeaways & Learned Skills

* Diagnosing Linux services using Systemd.
* Parsing and interpreting system logs via `journalctl`.
* Spotting and fixing syntax errors in OpenSSH.
* Leveraging `sshd -t` for pre-flight testing.
* Interpreting process exit status codes in Linux bash shells.
* Managing safe backup and restoration workflows.
* Handling runtime directory requirements (`/run/sshd`).
* Structuring post-mortem incident documentation.

> **Rule:** Never restart or reconfigure services blindly. Always diagnose symptoms, gather evidence from logs, validate hypotheses, and execute controlled remediation steps.
