## 10 Essential Navigation & Inspection Commands

1. **`pwd`** — Print the absolute path of the current working directory.
 ```
    pwd
 ```

2. **`ls -la`** — List all files including hidden ones with detailed permissions.
```ls -la /etc
```


3. **`cd`** — Change the current directory.
```bash
cd /home/user_vaio

```


4. **`tree -L 2`** — Display directory structure up to depth 2.
```bash
tree -L 2 /boot

```


5. **`df -h`** — Report file system disk space usage in human-readable format.
```bash
df -h

```


6. **`du -sh *`** — Estimate file space usage for directories.
```bash
du -sh /var/*

```


7. **`file`** — Determine file type.
```bash
file /boot/vmlinuz-6.12.113+deb13-amd64

```


8. **`find`** — Search for files in a directory hierarchy.
```bash
find /etc -name "*.conf" 2>/dev/null

```


9. **`which`** — Locate a command executable.
```bash
which git

```


10. **`stat`** — Display file or file system status (inode, size, permissions).
```bash
stat /etc/fstab

```



