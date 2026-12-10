## Objective

Practice using Linux pipes (`|`) to connect commands together without creating temporary files. The main goal was to extract, filter, sort, and count user shells from the `/etc/passwd` file using standard text-processing tools (`cut`, `sort`, `uniq`, `grep`, `wc`, and `tr`).

---

## Key Commands Reviewed

* **`cut`**: Extracts specific columns or fields from a file or input.
* **`sort`**: Sorts lines alphabetically or numerically.
* **`uniq`**: Removes or counts duplicate lines (requires sorted input to work properly).
* **`grep`**: Searches for specific text patterns inside lines.
* **`wc`**: Counts lines, words, or bytes.
* **`tr`**: Translates or transforms characters (e.g., lowercase to uppercase).

---

## Step-by-Step Practice

### 1. Extracting and Sorting Shells
The `/etc/passwd` file stores user information separated by colons (`:`). The 7th field represents the user's default login shell.

To extract all shells and sort them alphabetically:
```bash
cut -d: -f7 /etc/passwd | sort
```
* `-d:` sets the colon as the field delimiter.
* `-f7` selects the 7th column.
* `sort` groups identical shells together, which is necessary before counting them.

To see only unique shells without duplicates:
```bash
cut -d: -f7 /etc/passwd | sort | uniq
```

To count the total number of lines (entries) in the file:
```bash
cut -d: -f7 /etc/passwd | wc -l
```

---

### 2. Counting Users per Shell (Main Exercise)
To get a summary of how many users use each shell, ordered from most common to least common:

```bash
cut -d: -f7 /etc/passwd | sort | uniq -c | sort -rn
```

**How it works:**
1. `cut -d: -f7 /etc/passwd` gets the list of shells.
2. `sort` puts identical shells next to each other.
3. `uniq -c` counts how many times each shell repeats.
4. `sort -rn` sorts the final result numerically (`-n`) in reverse/descending order (`-r`).

*Note: Without `-rn`, `sort` would order the output alphabetically by the shell name instead of the count.*

---

### 3. Searching Specific Patterns (`grep`)
To count how many lines contain the word "bash":
```bash
grep -c bash /etc/passwd
```

**Important takeaway:** `grep -c` counts matching *lines*, not exact shell assignments. If a username or description happens to include the word "bash", it will also be counted. For a more exact match on the 7th field only, `awk` is a safer option:
```bash
awk -F: '$7 ~ /\/bash$/ {count++} END {print count+0}' /etc/passwd
```

---

### 4. Transforming Text (`tr`)
To list unique shells in uppercase:
```bash
cut -d: -f7 /etc/passwd | sort | uniq | tr a-z A-Z
```

I also tested extracting all usernames (field 1), converting them to uppercase, and sorting them:
```bash
cut -d: -f1 /etc/passwd | tr a-z A-Z | sort
```

---
