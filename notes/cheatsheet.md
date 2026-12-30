
# News commands:
## Git

### Init:
	This command in **GIT** empty the repository.
### Commit:
	Records changes to the repository. 
	An option example is -a or --all, modified and deleted, only if you already
	added those files to the repository (tracked). 
### Add:
	Add files contents to the index (list).






## SSH

### ssh-keygen:
	Authetication key via ssh to github.
	-t: use for a values "ed25519 (default)"


## Linux

### pwd: 
	Print the name of you actually directory
### ls: 
	List the contents
	-a: Put all
	-l: Long list format
	-h: Print sizes in the list
### tree: 
	List the contents like a tree format.
### less: 
	Display content file line by line.
### head: 
	Display firts 10 lines in file
	With specficication ex: 
	-n: Display the specfied number of lines.
### cat:
	Concatenate files and print on the standard output.
### tail:
	Output the last part of files
	With -n: Display the specfied number of lines.
### find: 
	Search files in a directory hierarchy.
### id: 
	Show the id of user

### chmod:
	Changes files mode in bits.
### ps aux: 
	List proccess, with user format:
		- a --> Incluyed all users proccess
		- u --> Show the %CPU, %MEM
		- x --> Procces without terminal (daemons, services)
### sleep: 
	Pause the execution process:
	With numbers, you can put days, seconds or infinity time.
	Example:
	With sleep 300 --> The duration is 5 minutes, because, 300 seconds is equal to 5 minutes.
	And with "&" you can put in background.
### kill:
	Terminate a process.
	With kill -15 PID --> End the process orderly. Is a SIGTERM (signal 15)
	With kill -9 PID --> Force to the kernel end the process immendiately. Is a SIGKILL (signal 9)

### dpkg:
	A tool used in Linux distributions to install, remove, run, and manage packages with the .deb extension

	Like apt or apt-get, it installs or searches for packages remotely in a cloud repository.
	In contrast, dpkg uses local packages; that is, it does not connect to the Internet, 
	does not check for missing updates or new files, and relies solely on the local package.
	
	Functions: 
	sudo dpkg -i name_of_pack.deb --> Install the package
	sudo dpkg -r name_of_pack --> Uninstall a package
	dpkg -l --> List all installed packages
	dpkg -l | grep name_of_pack --> Check whether a specific package is installed.
	dpkg -L --> Check which files belong to an installed package
	dpkg -S /your/route/to/file --> Find out which package a specific file on your system
	dpkg -s "package" --> Check the state package in the local database
	dpkg-query -W "package" --> Check the information of version installed.
		

### tree:
	List contents of directories
	
	- a --> Incluide hidden files tree -a
	- d --> Display directories only
	- L 2 --> Limits the directory traversal
	Data: No execute only tree without limits functions, because he's list all directories and systems complete.
	

# Linux / Bash Cheatsheet

## Session 01 - First Script

### Navigation and files

- `pwd`: Prints the current working directory.
- `ls -la`: Lists all files, including hidden files, with detailed information.
- `touch hola.sh`: Creates an empty file or updates its timestamp.
- `cat hola.sh`: Displays the contents of a file.

### Script execution

- `#!/usr/bin/env bash`: Specifies Bash as the script interpreter.
- `chmod +x hola.sh`: Adds execute permission to the script.
- `./hola.sh`: Executes the script from the current directory.

### System information

- `echo $USER`: Prints the current username.
- `hostname`: Displays the system hostname.
- `date`: Displays the current date and time.
- `echo $USER $(hostname)`: Prints the username and hostname.


## Bash Conditionals

### Conditional expressions

```bash
test -f /etc/passwd
```
Checks whether a regular file exists.

```bash
[ -f /etc/passwd ]
```
Checks whether the specified path is a regular file.

```bash
[[ -f /etc/passwd ]]
```
Checks whether a regular file exists using Bash conditional syntax.

## File operators

```bash
[[ -e "$FILE" ]]
```
Checks whether a path exists.

```bash
[[ -f "$FILE" ]]
```
Checks whether a regular file exists.

```bash
[[ -d "$DIR" ]]
```
Checks whether a directory exists.

```bash
[[ -r "$FILE" ]]
```
Checks whether the current user can read a file.

```bash
[[ -w "$FILE" ]]
```
Checks whether the current user can write to a file.

```bash
[[ -x "$FILE" ]]
```
Checks whether the current user can execute a file.

## Numeric comparison operators

```bash
[[ "$A" -eq "$B" ]]
```
Checks whether two integers are equal.

```bash
[[ "$A" -ne "$B" ]]
```
Checks whether two integers are different.

```bash
[[ "$A" -lt "$B" ]]
```
Checks whether A is less than B.

```bash
[[ "$A" -le "$B" ]]
```
Checks whether A is less than or equal to B.

```bash
[[ "$A" -gt "$B" ]]
```
Checks whether A is greater than B.

```bash
[[ "$A" -ge "$B" ]]
```
Checks whether A is greater than or equal to B.

## Root verification

```bash
[[ "$EUID" -eq 0 ]]
```
Checks whether the effective user ID is root.

## Logical operators

```bash
[[ CONDITION ]] && echo "Success"
```
Executes a command if the condition is true.

```bash
[[ CONDITION ]] || echo "Error"
```
Executes a command if the condition is false.

## Exit status

```bash
echo $?
```
Displays the exit status of the last command.

```bash
exit 0
```
Terminates the script successfully.

```bash
exit 1
```
Terminates the script with an error status.

## Redirection Operators

### 1. Redirect standard output

```bash
ls /etc > salida.txt
```

Redirects standard output to a file, overwriting its contents.

### 2. Append standard output

```bash
echo hola >> registro.txt
```

Appends standard output to the end of a file.

### 3. Redirect standard error

```bash
ls /noexiste 2> errores.txt
```

Redirects standard error to a file.

### 4. Redirect stdout and stderr

```bash
ls /etc /noexiste > todo.txt 2>&1
```

Redirects both standard output and standard error to the same file.

### 5. Use tee

```bash
echo hola | tee f.txt
```

Writes standard input to a file and standard output.

### 6. Log command execution

```bash
./deploy.sh > deploy.log 2>&1
```

Saves both standard output and standard error to a log file.

### 7. Display and save output

```bash
./deploy.sh 2>&1 | tee deploy.log
```

Displays command output on the terminal and saves it to a log file.

### 8. Redirect stdin

```bash
cat < entrada.txt
```

Reads standard input from a file.


## Network diagnostics

- `ip a`
  - Show network interfaces and their IP addresses.

- `ip r`
  - Display the kernel IP routing table.

- `ping -c 3 8.8.8.8`
  - Send three ICMP echo requests to test IP reachability.
