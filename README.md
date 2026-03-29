# OSS Audit — Python
### Open Source Software Capstone Project | VITyarthi

---

**Student Name:** [Aashvi Nisha]
**Registration Number:** [24BHI10055]
**Chosen Software:** Python (PSF License)
**Course:** Open Source Software (OSS NGMC)
**Repository:** `oss-audit-24BHI10055`

---

## About This Project

This repository contains the shell scripts and supporting files for the Open Source Audit capstone project. The project audits **Python** — one of the world's most widely used open-source programming languages — examining its origin, license, Linux footprint, FOSS ecosystem, and ethical standing as a piece of free software.

Python was created by **Guido van Rossum** and first released in **1991**. It is governed by the **Python Software Foundation (PSF)** and licensed under the **PSF License**, a permissive free software license that grants all four freedoms defined by the Free Software Foundation.

---

## Shell Scripts

Five shell scripts are included in this repository, each targeting a specific concept from the course.

### Script 1 — System Identity Report
**File:** `script1_system_identity.sh`

Displays a system welcome screen showing Linux distribution, kernel version, logged-in user, home directory, uptime, current date/time, and the open-source license covering the OS.

**Concepts used:** Variables, `echo`, command substitution `$()`, string formatting.

**How to run:**
```bash
chmod +x script1_system_identity.sh
./script1_system_identity.sh
```

---

### Script 2 — FOSS Package Inspector
**File:** `script2_package_inspector.sh`

Checks whether Python is installed, retrieves its version and location, attempts to fetch package manager metadata (apt/rpm), and uses a `case` statement to print philosophy notes for various known open-source packages.

**Concepts used:** `if-then-else`, `case` statement, `command -v`, `dpkg`/`rpm`, pipes with `grep`, `awk`.

**How to run:**
```bash
chmod +x script2_package_inspector.sh
./script2_package_inspector.sh
```

---

### Script 3 — Disk and Permission Auditor
**File:** `script3_disk_auditor.sh`

Loops through a list of important system directories and reports their permissions, owner, and disk usage. Also audits Python-specific directories on the system.

**Concepts used:** `for` loop, arrays, `ls -ld`, `du -sh`, `awk`, `cut`, conditional directory checks.

**How to run:**
```bash
chmod +x script3_disk_auditor.sh
./script3_disk_auditor.sh
```

---

### Script 4 — Log File Analyzer
**File:** `script4_log_analyzer.sh`

Reads a log file line by line, counts how many lines match a given keyword (default: `error`), simulates a do-while retry loop if the file is empty, and prints the last 5 matching lines.

**Concepts used:** `while read` loop, `if-then`, counter variables, command-line arguments (`$1`, `$2`), `grep`, `tail`, `wc`.

**How to run:**
```bash
chmod +x script4_log_analyzer.sh

# Basic usage (searches for 'error' by default)
./script4_log_analyzer.sh /var/log/syslog

# Custom keyword
./script4_log_analyzer.sh /var/log/syslog warning

# On RHEL/CentOS/Fedora systems
./script4_log_analyzer.sh /var/log/messages error
```

**Dependencies:** A readable log file on the system. Common paths: `/var/log/syslog` (Debian/Ubuntu), `/var/log/messages` (RHEL/Fedora).

---

### Script 5 — Open Source Manifesto Generator
**File:** `script5_manifesto_generator.sh`

Prompts the user for three interactive answers and composes a personalised open source philosophy statement, saving it to a `.txt` file and displaying it on screen.

**Concepts used:** `read` for user input, string concatenation, file writing with `>` and `>>`, `date` command, alias concept (demonstrated via comment).

**How to run:**
```bash
chmod +x script5_manifesto_generator.sh
./script5_manifesto_generator.sh
```
The output will be saved as `manifesto_<yourusername>.txt` in the current directory.

---

## Running All Scripts at Once

```bash
# Make all scripts executable
chmod +x *.sh

# Run each script
./script1_system_identity.sh
./script2_package_inspector.sh
./script3_disk_auditor.sh
./script4_log_analyzer.sh /var/log/syslog error
./script5_manifesto_generator.sh
```

---

## Dependencies

| Dependency | Purpose | Install |
|---|---|---|
| `bash` | Shell interpreter (≥ 4.0) | Pre-installed on all Linux systems |
| `python3` | Required for Script 2 & 3 | `sudo apt install python3` or `sudo dnf install python3` |
| `dpkg` or `rpm` | Package info in Script 2 | Pre-installed on respective distros |
| `du`, `df`, `ls` | Disk auditing in Script 3 | Pre-installed (GNU coreutils) |
| `grep`, `awk`, `cut` | Text processing | Pre-installed (GNU coreutils) |

---

## Project Structure

```
oss-audit-[rollnumber]/
├── README.md
├── script1_system_identity.sh
├── script2_package_inspector.sh
├── script3_disk_auditor.sh
├── script4_log_analyzer.sh
└── script5_manifesto_generator.sh
```

---

## References

- Python Software Foundation: https://www.python.org/psf/
- PSF License: https://docs.python.org/3/license.html
- GNU Free Software Definition: https://gnu.org/philosophy/free-sw.html
- Open Source Initiative: https://opensource.org/osd
- The Linux Command Line (Shotts): https://linuxcommand.org

---

*This project was submitted as part of the Open Source Software (OSS NGMC) capstone at VITyarthi.*
