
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

### Documentation

- `man chmod`: Opens the manual page for chmod.
- `chmod --help`: Displays command usage information.
