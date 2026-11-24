# Bash Variables and Quotes

## Overview

This project explores Bash variables, single and double quotes, user input, and command substitution.


## Learning Objectives

- Understand Bash variables.
- Learn the difference between single and double quotes.
- Capture user input using `read -p`.
- Use command substitution with `$(...)`.
- Create and execute Bash scripts.
- Manage file permissions with `chmod +x`.

## Project Structure

```text
bash-variables-and-quotes/
├── README.md
├── info_sistema.sh
└── notes/
    └── variables-y-comillas.md
```

## Commands Practiced

```bash
nombre=Ana
echo "Hola $nombre"
echo 'Hola $nombre'
read -p 'Nombre: ' n
```

## Script Execution

Make the script executable:

```bash
chmod +x info_sistema.sh
```

Execute it:

```bash
./info_sistema.sh
```

Alternatively:

```bash
bash info_sistema.sh
```

## Technologies

- Linux
- Bash
- Shell Scripting
- Git
- GitHub

## What I Learned

- Variable assignment and expansion.
- Quoting rules in Bash.
- Interactive input with `read`.
- Command substitution using `$(...)`.
- Basic script permissions and execution.
