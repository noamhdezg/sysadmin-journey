# Day library 1:
## Connect SSH to VAIO.
 * Connected to a Debian server via SSH from the VAIO laptop, we check the ip and the user
 * We had no problems with the connection in Lenovo terminal.
 * And add a new user and new group, via the Lenovo terminal
```
Commands:
ip a 			  --> Check the IP address
systemctl status ssh      --> Check the SSH status
(Lenovo) ssh user@IP-VAIO --> Connect via SSH
```


# View and search files.
Today, we looked at new Linux terminal commands:

* **`less`**: Used to view a file line by line (interactively).
* **`head`**: Displays the first 10 lines of a file by default.
  * With the **`-n`** option, you can specify the exact number of lines you want `head` to display.
* **`cat`**: Used to concatenate and print files to the terminal output.
* **`tail`**: Outputs the last part of a file (default 10 lines).
  * Also accepts the **`-n`** option to specify the exact number of lines.
* **`find`**: Used to search for files and directories in a specific path.

---

## Practical Examples & Practice Commands

### 1. Find files modified in `/etc` within the last 7 days
```
find /etc -mtime -7
```

### 2. Find the top 5 largest files or directories in `/var`
```
sudo du -ah /var | sort -rh | head -5
```

### 3. View the last 20 lines of the dpkg package log
```
sudo tail -n 20 /var/log/dpkg.log
```

# Day 2 library: 
## Create a group and user in VAIO

# User, Group, and Permission Management

Today, we worked with Linux commands to manage system users, groups, and directory permissions:

* **`adduser`**: Creates a new user interactively, setting up their home directory, password, and user info.
* **`groupadd`**: Creates a new group on the system.
* **`usermod`**: Modifies an existing user's attributes (e.g., adding a user to supplementary groups using **`-aG`**).
* **`chgrp`**: Changes the group ownership of files or directories.
* **`chmod`**: Changes access permissions for files and directories.
* Accepts octal values like **`2770`** (where `2` sets the **SGID** bit, forcing new files in the directory to inherit the directory's group).
* Accepts symbolic modes like **`g+s`** to enable the **SGID** bit.


* **`mkdir`**: Creates new directories (`sudo` was required when writing to `/srv`).

---

## Practical Examples & Practice Commands

### 1. Create two new users interactively

```bash
sudo adduser ana
sudo adduser luis

```

### 2. Create a new group called `proyecto`

```bash
sudo groupadd proyecto

```

### 3. Add users `ana` and `luis` to the `proyecto` group

```bash
sudo usermod -aG proyecto ana
sudo usermod -aG proyecto luis

```

### 4. Create a shared project directory under `/srv`

```bash
sudo mkdir /srv/project-lab

```

### 5. Change the group ownership of `/srv/` to `proyecto`

```bash
sudo chgrp proyecto /srv/

```

### 6. Set SGID and full permissions for owner/group on the project directory

```bash
sudo chmod 2770 /srv/project-lab/

```

---

## Command Output Verification

Checking the permissions with `ls -l /srv` confirms the setup:

```bash
drwxrws--- 2 root proyecto 4096 oct 31 07:30 project-lab

```

> **Note on Permissions:**
> * `rwx` (Owner - `root`): Full read, write, and execute access.
> * `rws` (Group - `proyecto`): Read, write, and execute access, with **SGID** (`s`) enabled so any file created inside automatically belongs to the `proyecto` group.
> * `---` (Others): Restricted access.
---

# 3 Lab Diary: Managing Services with systemctl

**Objective:** Understand and apply system service unit management on Linux using `systemctl` (`start`, `stop`, `enable`, `disable`, `status`) and inspect failed services.

---

## 1. Laboratory Documentation (Main Practice)

### 1.1 Status Check and Failed Services Inspection

- **Action performed:** Checked the status of the SSH service and listed any failed system units.
- **Commands executed:**
  ```bash
  systemctl status ssh
  systemctl list-units --failed
  ```
- **Result:** 
  * `systemctl status ssh` showed the `ssh.service` unit as `active (running)`.
  * `systemctl list-units --failed` returned `0 loaded units listed`, confirming that no services are currently in a failed state.

---

### 1.2 Management Lifecycle (`stop` / `start` / `disable` / `enable`)

#### Service: `ssh`
- **Action performed:** Stopped and disabled the SSH service to verify immediate and persistent state changes.
- **Commands executed:**
  ```bash
  sudo systemctl stop ssh
  sudo systemctl disable ssh
  systemctl status ssh
  ```
- **Result:** The service transitioned to `inactive (dead)` state and its boot configuration changed to `disabled`. It was subsequently reactivated with:
  ```bash
  sudo systemctl enable --now ssh
  ```

#### Service: `cron`
- **Action performed:** Enabled and started the scheduled tasks service (`cron`) simultaneously.
- **Commands executed:**
  ```bash
  sudo systemctl enable --now cron
  systemctl status cron
  ```
- **Result:** The `cron.service` unit became active (`active (running)`) and was configured to start automatically at boot time (`enabled`).

---

## 2. Lab Summary

Today, I practiced managing system services on Linux using `systemctl` commands. I checked the status of `ssh` and `cron` services, toggled their runtime states, and verified system health with `systemctl list-units --failed`. Finally, I re-configured SSH to run on a custom port and validated the unit configuration.

---

## 3. Lab Extension / Variant 

### Scenario: Configuring SSH on an Alternative Port (Port 2222)

- **Objective:** Change the default listening port for the SSH service to test service configuration reload.
- **Steps taken:**
  1. Edited the OpenSSH configuration file `/etc/ssh/sshd_config` to change the directive `Port 22` to `Port 2222`.
  2. Restarted the SSH service using `systemctl`.
  3. Verified sockets and service status.
- **Commands executed:**
  ```bash
  sudo sed -i 's/#Port 22/Port 2222/' /etc/ssh/sshd_config
  sudo systemctl restart ssh
  systemctl status ssh
  sudo ss -tulpn | grep 2222
  ```
- **Result:**
  * The `ssh.service` unit restarted successfully.
  * The command `ss -tulpn` confirmed that `sshd` is listening for incoming connections on the socket `0.0.0.0:2222` instead of the default port 22.

# 4 Lab Diary: Automatic updates (unattended-upgrades)

- **Preview before the content:**
  * Installed the `unattended-upgrades`
  * Review the automatization updates configuration
  * Checked the APT periodic settings
  * Executed a `dry-run` to simulate the updates automatic
  * Inspected the logs files
- **Commands used:**
```bash
sudo apt update -> Updates the list packages
sudo apt install unattended-upgrades -> Install the package necessary for this lab
dpkg -l unattended-upgrades -> Check if the package is successfully install
sudo nano /etc/apt/apt.conf.d/50unattended-upgrades -> Consult the setting of the updates allowed
cat /etc/apt/apt.conf.d/20auto-upgrades -> Inspect the regularity of the updates
systemctl list-timers --all | grep apt -> Checks timers of APT
sudo unattended-upgrade --dry-run -d -> take a dry test (verify the mechanism, not install anything)
ls /var/log/unattended-upgrades/ -> List the directory of the logs
```
- **Aside:**
The command `cat /etc/apt/apt.conf.d/20auto-upgrades` 
does not exist by default in Debian; the package is installed, 
but does not create the configuration file.
I use the assistant of configuration:
sudo dpkg-reconfigure -plow unattended-upgrades
Reconfigure the package and change the preferences.
With -plow give an interface with questions.

- **Clonlusion:**
The package was installed successfully, but I reviewed and solved a one unreal file. 
Its configuration was reviewed to understand which package origins are allowed and how automatic updates are scheduled.
A **dry run** was performed to simulate the update process without installing packages. 
Finally, the log directory was inspected to verify the available execution records.
