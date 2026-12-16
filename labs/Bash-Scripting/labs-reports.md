# Labs scripts reports

### System Information (sysinfo.sh)

1. I created a bash file with the system information:
- On this file, I put commands for the information in the system. 
- I used "echo" and Linux commands.

2. When you run the script, if there are no errors in your script, the information is shown on your screen.

To verify, use echo $?: if it returns 0, that's good (no error); 
otherwise, if it returns another number, there is an error and the script is not correct.


# SSH Failed Login Analysis Lab

Today I checked the SSH service logs on Ubuntu using `journalctl`.
I filtered the failed password attempts and counted which IPs tried to connect the most.
I also extracted the targeted usernames and checked how `awk` handles fields from the end of the line.

## What I Did
- Checked the last 20 lines of the `ssh` unit with `journalctl` to verify the service was running.
- Filtered `Failed password` lines using `--no-pager` so the output wouldn't get stuck in `less`.
- Used `awk`, `sort`, `uniq -c`, and `head` to rank the source IPs and see which user was being targeted.
- Checked the exit codes with `echo $?` (got `0`, so the commands ran fine).

## Commands & Output

### Recent SSH logs
```bash
journalctl -u ssh -n 20

```

Output:

```text
dic 11 16:15:10 sysadmin systemd[1]: Starting ssh.service - OpenBSD Secure Shell serv>
dic 11 16:15:10 sysadmin sshd[341840]: Server listening on 0.0.0.0 port 22.
dic 11 16:15:10 sysadmin sshd[341840]: Server listening on :: port 22.
dic 11 16:15:10 sysadmin systemd[1]: Started ssh.service - OpenBSD Secure Shell serve>

```

### Failed password entries

```bash
sudo journalctl -u ssh --no-pager | grep 'Failed password'

```

Output:

```text
sep 13 11:16:18 debian sshd-session[851]: Failed password for labuser from <IP_1> port 56484 ssh2
sep 13 11:16:29 debian sshd-session[851]: Failed password for labuser from <IP_1> port 56484 ssh2
oct 17 11:40:02 debian sshd-session[1448]: Failed password for labuser from <IP_2> port 38736 ssh2
oct 17 11:40:09 debian sshd-session[1448]: Failed password for labuser from <IP_2> port 38736 ssh2
oct 17 13:47:36 debian sshd-session[1417]: Failed password for labuser from <IP_2> port 51236 ssh2
oct 19 18:25:20 debian sshd-session[1439]: Failed password for labuser from <IP_2> port 42046 ssh2
nov 10 15:55:16 debian sshd-session[1434]: Failed password for labuser from <IP_3> port 44126 ssh2

```

### Top source IPs by failed attempts

```bash
sudo journalctl -u ssh --no-pager | grep Failed | awk '{print $(NF-3)}' | sort | uniq -c | sort -rn | head

```

Output:

```text
4 <IP_2>
2 <IP_1>
1 <IP_3>

```

### Targeted usernames

```bash
sudo journalctl -u ssh --no-pager | grep 'Failed password' | awk '{for(i=1;i<=NF;i++) if($i=="for") {if($(i+1)=="invalid" && $(i+2)=="user") print $(i+3); else print $(i+1)}}' | sort | uniq -c | sort -rn | head

```

Output:

```text
7 labuser
```

## Explain NF

In `awk`, `NF` is the total number of fields in a line, so `$(NF-3)` counts 3 columns back from the end. Since standard SSH log lines end with `from <IP> port <PORT> ssh2`, `NF` is `ssh2` and `$(NF-3)` lands right on the IP. Counting from the end is useful because the left side of the log changes length depending on whether the username exists or says `invalid user`.


