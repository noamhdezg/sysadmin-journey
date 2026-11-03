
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
