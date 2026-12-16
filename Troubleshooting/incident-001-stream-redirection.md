# INCIDENT-001: Stream Redirection Ordering and `exec` Precedence in `backup_sim.sh`

## Context & Symptom
During automated runs of `backup_sim.sh`, error logs were either printed to `stdout` or dropped entirely when invoked with misordered shell redirections (`2>&1 > output.log`), or silently overridden by internal script descriptors.

## Root Cause
1. **Left-to-right redirection parsing:** Running `2>&1 > output.log` duplicates `FD 1` (still pointing to `/dev/pts/X`) into `FD 2` *before* redirecting `FD 1` to the file, leaving `stderr` attached to the terminal.
2. **Internal `exec` override:** Calling `exec >> activity.log 2>> error.log` inside the script replaces the process's kernel file descriptors at runtime, discarding any redirections passed by the caller.

## Verification (`/proc/<PID>/fd`)
Inspected live file descriptors using `ls -la /proc/$(pgrep -f backup_sim.sh)/fd`:

**Before internal `exec` (attached to terminal):**
```text
lrwx------ 1 user user 64 Dec 12 16:00 0 -> /dev/pts/0
lrwx------ 1 user user 64 Dec 12 16:00 1 -> /dev/pts/0
lrwx------ 1 user user 64 Dec 12 16:00 2 -> /dev/pts/0
```

**After internal `exec` (persistent append logs):**
```text
lrwx------ 1 user user 64 Dec 12 16:05 0 -> /dev/pts/0
l-wx------ 1 user user 64 Dec 12 16:05 1 -> /home/user/projects/backup-sim/logs/activity.log
l-wx------ 1 user user 64 Dec 12 16:05 2 -> /home/user/projects/backup-sim/logs/error.log
```

**Interactive `stderr` isolation via process substitution (`>(...)`):**
When running `./backup_sim.sh > /dev/null 2> >(tee -a errors_only.log >&2)` without internal `exec`:
```text
lrwx------ 1 user user 64 Dec 12 16:08 0 -> /dev/pts/0
l-wx------ 1 user user 64 Dec 12 16:08 1 -> /dev/null
l-wx------ 1 user user 64 Dec 12 16:08 2 -> pipe:[184920]
```

## Fix & Operational Patterns
* **Unattended execution (`backup_sim.sh`):** Enforced persistent logging directly below the shebang so log capture does not depend on caller invocation syntax:
  ```bash
  #!/usr/bin/env bash
  exec >> activity.log 2>> error.log
  set -u
  ```
* **Interactive debugging:** Used process substitution to mirror `stderr` to disk without cluttering `stdout` or creating temporary files:
  ```bash
  ./backup_sim.sh > /dev/null 2> >(tee -a errors_only.log >&2)
  ```
