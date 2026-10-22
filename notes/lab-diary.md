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
