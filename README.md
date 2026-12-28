<h1 align="center">SysAdmin Journey</h1>

<p align="center">
    <b>My hands-on journey to become a Systems Administrator. Here I share what I learn and the projects I build while working with Linux, Bash, systemd, SSH, and virtualization.</b>
</p>

<p align="center">
    <img src="https://img.shields.io/badge/Status-IN%20PROGRESS-blue" alt="Status">
    <img src="https://img.shields.io/badge/OS-Debian%20%2F%20Ubuntu-orange" alt="OS">
    <img src="https://img.shields.io/badge/Tools-Git%20%7C%20Bash%20%7C%20SSH%20%7C%20systemd%20%7C%20KVM-green" alt="Tools">
    <img src="https://img.shields.io/badge/License-MIT-lightgrey" alt="License">
</p>

---

## Table of Contents

- [Project Description](#project-description)
- [Repository Features](#repository-features)
- [Directory Structure](#directory-structure)

---

## Project Description

This repository is where I share my progress in Linux System Administration (**SysAdmin**).
I use it to save my notes, practice with Linux commands, build Bash scripts, and work on small projects. I also add reports about problems I find and how I solve them.
My main goal is to get more experience with Linux systems and learn how to manage and maintain them.

---

## Repository Features

- **Linux Basics & FHS:** Learning how the Linux file system works, file permissions (`chmod`, `chown`, `SGID`), pipes, filters, and package management with `apt` and `dpkg`.

- **Bash Scripting & Automation:** Learning Bash scripting through practical exercises. I practice variables, functions, conditionals, loops, arguments, redirections, `sed`, `awk`, and error handling. I also validate my scripts using ShellCheck.

- **Services & Security:** Creating and managing `systemd` services and timers. I practice security settings such as `ProtectSystem=strict`, `NoNewPrivileges`, and `LogsDirectory`. Other topics include SSH security and automatic updates with `unattended-upgrades`.

- **Virtualization & Labs:** Setting up virtual machines with `KVM` and `libvirt`. I use Debian and Ubuntu to build and test my own lab environments.

- **Troubleshooting:** Writing reports about problems encountered while working with Linux. These include service startup problems, file redirection errors, and Bash script issues. I document how I investigate, identify, and solve each problem.

**Note:** Reusable Linux administration and Bash automation tools are maintained separately in [scripts](https://github.com/noamhdezg/scripts).

---

## Directory Structure

```text
sysadmin-journey/
├── LICENSE
├── README.md
│
├── docs/
│   └── images/
│       ├── command-find.png
│       └── command-locate.png
│
├── labs/
│   ├── README.md
│   └── bash-scripting/
│       ├── README.md
│       ├── labs-reports.md
│       │
│       ├── exercises/
│       │   ├── backup-basic.sh
│       │   ├── backup-sim.sh
│       │   ├── check-system.sh
│       │   ├── disk-usage.sh
│       │   └── sysinfo-vaio.sh
│       │
│       └── bash-config-stream-lab/
│           ├── README.md
│           ├── check_hosts.sh
│           ├── hosts_input.txt.example
│           ├── services.conf.example
│           └── toggle_services.sh
│
├── notes/
│   ├── cheatsheet.md
│   ├── first-vm-km.md
│   ├── guide-pract.md
│   ├── lab-diary.md
│   ├── pipes-filters.md
│   │
│   ├── bash-variables-and-quotes/
│   │   ├── README.md
│   │   └── info_system.sh
│   │
│   └── Projects/
│       ├── date-service/
│       │   ├── README.md
│       │   ├── date.service
│       │   ├── date.sh
│       │   └── date.timer
│       │
│       ├── guide-fhs/
│       │   ├── 10-essential-nav.md
│       │   ├── README.md
│       │   └── fhs.md
│       │
│       └── users-and-groups/
│           └── README.md
│
└── troubleshooting/
    ├── incident-001-stream-redirection.md
    ├── missing-config-file.md
    ├── ssh_nostart.md
    └── bash-ts/
        ├── report-ts.md
        └── script.sh
```

## Related Repositories

### Linux System Administration Scripts

A separate collection of reusable Bash tools for Linux system administration, monitoring, troubleshooting and automation.

Repository: [noamhdezg/scripts](https://github.com/noamhdezg/scripts)
