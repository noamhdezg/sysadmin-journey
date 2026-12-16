# Troubleshooting Report: Script Does Not Execute
**Issue:** Script execution failure
## 1. Objective

The objective of this lab was to learn how to find and fix common problems that stop a Bash script from running.

I worked with three common problems: missing execution permissions, an incorrect shebang and Windows line endings (CRLF).

I also practised using basic Linux commands to check and debug scripts.

## 2. Symptoms

During the lab, I found three different errors:

- **Permission denied:** The script could not run because it did not have execution permissions.
- **Bad interpreter:** The script had an incorrect interpreter path in the first line (shebang).
- **CRLF error:** The script had Windows line endings, which caused problems when running it on Linux.

These errors stopped the script from running correctly.

## 3. Hypotheses

Before fixing the problems, I thought about the possible causes.

- The script might be missing the execute permission.
- The shebang might point to a wrong or missing Bash location.
- The file might have Windows line endings instead of Linux line endings.

I decided to check each possibility before making changes.

## 4. Tests and Commands

First, I checked the file permissions:

```bash
ls -l script.sh
```

I found that the file did not have the execute permission.

Next, I checked the file format:

```bash
file script.sh
```

This command helped me identify the CRLF line endings.

Then, I checked the first line of the script:

```bash
head -n 1 script.sh
```

I found that the shebang was incorrect.

I also used these commands:

```bash
bash -x script.sh
```

This showed me the commands being executed by Bash and helped me understand what was happening inside the script.

Finally, I ran:

```bash
shellcheck script.sh
```

This tool checked the script and helped me find possible shell script problems.

## 5. Root Causes

After running the tests, I found three problems:

1. The script did not have execution permissions.
2. The shebang contained an incorrect interpreter path.
3. The file used CRLF line endings instead of LF.

These were the reasons why the script did not run correctly.

## 6. Solutions

I fixed the problems one by one.

**First: Fix execution permissions**

```bash
chmod +x script.sh
```

This added the execute permission to the file.

**Second: Fix the shebang**

I changed the first line to:

```bash
#!/usr/bin/env bash
```

This allowed the system to find Bash using the PATH environment variable.

**Third: Fix Windows line endings**

```bash
dos2unix script.sh
```

This converted the CRLF line endings to the Linux format (LF).

## 7. Final Verification

After applying the fixes, I checked the file again:

```bash
ls -l script.sh
file script.sh
head -n 1 script.sh
```

Then, I ran the script:

```bash
./script.sh
```

The script executed correctly and displayed the expected output.

I also used:

```bash
bash -x script.sh
shellcheck script.sh
```

to check its execution and look for possible script problems.

## 8. Conclusion

In this lab, I learned how to troubleshoot common problems with Bash scripts.

I understood the difference between permission errors, incorrect shebangs and CRLF line endings.

I also learned that it is important to check the file before trying to fix it.

The most useful commands for this task were `ls -l`, `file`, `bash -x` and `shellcheck`.

Now I have a better understanding of how to find the cause of a script execution problem and fix it step by step.

**What I learned:** It is better to check the problem first, understand the error and then apply the correct solution instead of changing things without knowing the cause.

---
