
# Scripts Directory

This directory contains Bash scripts for common Linux system administration tasks.

## Available Scripts

| Script | Description |
|---|---|
| sysinfo.sh | Displays basic system information. |
| disk-usage.sh | Displays filesystem disk usage. |
| backup.sh | Creates a compressed backup of the home directory. |
| sysinfo-vaio.sh | Displays detailed system information along with available functions. |
## Requirements

- Linux
- Bash
- Standard Linux utilities
- ShellCheck (for code validation)

## Execution

From the repository root:

```bash
./scripts/sysinfo.sh
./scripts/disk-usage.sh
./scripts/backup.sh
```

## Code Validation

Validate all scripts with:

```bash
shellcheck -s bash scripts/*.sh
```
