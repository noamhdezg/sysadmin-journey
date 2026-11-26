#!/bin/bash

# =================================
# SYSTEM INFORMATION SCRIPT
# File: sysinfo.sh
# Description: Displays Linux system information
# =================================

echo "==== SYSTEM INFORMATION ===="

echo
echo "(1) Hostname"
hostname

echo
echo "(2) Kernel version:"
uname -r

echo
echo "(3) System Uptime"
uptime -p

echo
echo "(4) Memory Information"
free -h

echo
echo "(5) Disk Information"
df -h /

echo
echo "============================="
echo "System information completed"
echo "============================="

exit 0
