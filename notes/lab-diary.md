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

