#!/usr/bin/env bash

set -euo pipefail

check_root() {
	[[ "$EUID" -eq 0 ]]
}


print_header() {
	local title="$1"
	printf '\n=== %s ===\n' "$title"

}


get_system_info() {
	print_header "SYSTEM INFORMATION"
	local hostname kernel uptime
	hostname=$(hostname)
	kernel=$(uname -r)
	uptime=$(uptime -p)

	printf 'Host:	%s\n' "$hostname"
	printf 'Kernel:	%s\n' "$kernel"
	printf 'Uptime:	%s\n' "$uptime"
}

get_cpu_info() {
	print_header "CPU"
        LC_ALL=C lscpu | grep -E 'Model name|CPU\(s\)|Thread|Core|Socket' || true
}

get_memory_info() {
	print_header "RAM and SWAP"
	free -h
}

get_storage_info() {
	print_header "STORAGE AND PARTITIONS"
	printf -- '-- Hard Disk --\n'
	lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINT

	printf -- '-- Disk Space Usage --\n'
	df -hT -x tmpfs -x devtmpfs -x squashfs
}

get_network_info() {
	print_header "NETWORK"
	if command -v ip >/dev/null 2>&1; then
	   printf -- '-- Interfaces --\n'
	   ip -brief addr

	   printf -- '-- Routes --\n'
	   ip route
	else
	   printf 'Command not found\n' >&2
	fi
}

main() {

if ! check_root; then
    printf 'Warning: Executing without root privileges...\n' >&2
fi

check_root

printf '========================================\n'
printf 'REPORT PREPARED ON:\n'
printf 'Date: %s\n' "$(date '+%Y-%m-%d %H:%M:%S')"
printf '========================================\n'


get_system_info
get_cpu_info
get_memory_info
get_storage_info
get_network_info

printf "\nReport successfully completed\n"
return 0

}

main "$@"
