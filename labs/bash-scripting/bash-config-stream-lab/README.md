# Bash Arrays, Sed and Redirections

## What I learned

- **Bash arrays:** When working with arrays, it is better to use `"${array[@]}"`. This helps to keep each element separate, even when it contains spaces.

- **Sed:** I learned that `sed -i` does not change the original file directly. It creates a temporary file and then replaces the old one. This means the file gets a new inode. If a backup is created with `.bak`, the original file is saved there.

- **Regular expressions:** Using `^` at the beginning and `$` at the end helps to find the exact line we want. For example, `^service_ssh=disabled$` only matches that exact line and does not change similar lines such as `service_ssh_backup=disabled`.

## Problem I had and how I fixed it

While testing the script, I noticed that `errors.log` showed the same ping error three times:

`ping: : Nombre o servicio desconocido`

Also, `reachable.log` was empty.

After checking the script, I found the problem. I had used `hosts` in the `while read` loop, but inside the ping command I used `$host`.

Because the variable name was different, Bash did not find the correct value and tried to ping an empty address.

I fixed it by using the same variable name in both places.

## How to avoid this problem

One useful thing I learned is to use `set -u` in Bash scripts. It helps to detect variables that have not been defined. This way, the script can show an error instead of using an empty value.

Overall, this exercise helped me understand arrays, file changes with `sed` and how to manage standard output and errors in Bash.


## Usage

- Prepare the lab directory and copy the sample input files:
   ```bash
   mkdir -p /tmp/lab_bash_sed
   cp services.conf.example /tmp/lab_bash_sed/services.conf
   cp hosts_input.txt.example hosts_input.txt
   ```
- Run the scripts:
   ```bash
   ./toggle_services.sh
   ./check_hosts.sh
   ```
