# User and permissions

Understanding Linux file permissions is very important for system administration. In Linux, every file and directory has permissions that control who can read, write, or execute it.

---

## 1. Types of Users and Permissions

### User Types
* **Owner (`u`)**: The user who owns the file.
* **Group (`g`)**: The group of users who share the same access level.
* **Others (`o`)**: Every other user on the system.
* **All (`a`)**: Represents all three categories above (Owner, Group, Others).

### Permission Types

| Symbolic | Numeric | Permission | File Meaning | Directory Meaning |
| :---: | :---: | :--- | :--- | :--- |
| `r` | **4** | **Read** | View the content of the file. | List the files inside the directory (e.g., `ls`). |
| `w` | **2** | **Write** | Modify or edit the file. | Create, delete, or rename files in the directory. |
| `x` | **1** | **Execute** | Run the file as a script or program. | Enter or access the directory (e.g., `cd`). |
| `-` | **0** | **No Permission** | No access granted. | No access granted. |

---

## 2. Common Permissions Reference Table

In Linux, you can calculate permissions by adding the numeric values together. For example: `4 (Read) + 2 (Write) + 1 (Execute) = 7`.

| Octal Code | Symbolic | Description | Common Use Case |
| :---: | :---: | :--- | :--- |
| `777` | `rwxrwxrwx` | Full access for everyone. | **Unsafe!** Rarely used in production. |
| `755` | `rwxr-xr-x` | Owner can do everything; Group and Others can read and execute. | Standard for executables and directories. |
| `700` | `rwx------` | Full access only for the Owner. | Private directories or sensitive scripts. |
| `644` | `rw-r--r--` | Owner can read/write; Group and Others can only read. | Standard permission for regular files. |
| `600` | `rw-------` | Read and write access only for the Owner. | Private files (e.g., SSH keys, configuration files). |
| `400` | `r--------` | Read-only access for the Owner only. | Highly confidential read-only files. |

---

## 3. Practical Examples with Commands

### Checking Permissions
To see the permissions of files in your current directory, use the `ls -l` command:

```bash
ls -l file.txt
```

**Example output:** `-rw-r--r-- 1 sysadmin devgroup 1024 Oct 31 10:00 file.txt`
* `-`: File type (`-` for regular file, `d` for directory).
* `rw-`: Owner permissions (Read, Write).
* `r--`: Group permissions (Read-only).
* `r--`: Others permissions (Read-only).

---

### Changing Permissions (`chmod`)

You can change file permissions using two methods: **Absolute (Numeric)** mode or **Symbolic** mode.

#### A. Numeric Mode Examples

1. **Make a file private (Read/Write for owner only):**
   ```bash
   chmod 600 secret.txt
   ```

2. **Make a script executable for everyone:**
   ```bash
   chmod 755 backup_script.sh
   ```

3. **Set standard permissions for a directory:**
   ```bash
   chmod 755 /var/www/html
   ```

#### B. Symbolic Mode Examples

1. **Add execute permission to the owner:**
   ```bash
   chmod u+x script.sh
   ```

2. **Remove write permission from group and others:**
   ```bash
   chmod go-w document.txt
   ```

3. **Give read and write access to all users:**
   ```bash
   chmod a+rw shared.txt
   ```

---

### Changing Ownership (`chown` and `chgrp`)

1. **Change the owner of a file:**
   ```bash
   sudo chown alex report.txt
   ```

2. **Change both owner and group of a file:**
   ```bash
   sudo chown alex:devgroup report.txt
   ```

3. **Change ownership recursively for a directory and its content:**
   ```bash
   sudo chown -R alex:devgroup /var/www/project
   ```

4. **Change only the group of a file:**
   ```bash
   chgrp devgroup report.txt
   ```
