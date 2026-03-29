#!/bin/bash
# ============================================================
# Script 3: Disk and Permission Auditor
# Author: Aashvi Nisha | Reg. No.:24BHI10055
# Course: Open Source Software
# Description: Loops through key system directories and
#              reports permissions, owner, and disk usage.
#              Also checks Python's config directory.
# ============================================================

# Array of important system directories to audit
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/usr/lib" "/opt")

echo "========================================================"
echo "         Disk and Permission Auditor                    "
echo "========================================================"
echo ""
printf "  %-20s %-25s %-10s\n" "Directory" "Permissions / Owner" "Size"
echo "  --------------------------------------------------------------------"

# --- For loop: iterate over each directory in the array ---
for DIR in "${DIRS[@]}"; do

    # Check if the directory actually exists on this system
    if [ -d "$DIR" ]; then
        # Extract permissions and owner/group using ls -ld and awk
        # awk splits the ls output by spaces: $1=perms, $3=owner, $4=group
        PERMS=$(ls -ld "$DIR" | awk '{print $1, $3":"$4}')

        # Get human-readable size using du (disk usage)
        # 2>/dev/null suppresses permission denied errors
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)

        # Print formatted row
        printf "  %-20s %-25s %-10s\n" "$DIR" "$PERMS" "${SIZE:-N/A}"
    else
        # Directory does not exist on this system
        printf "  %-20s %s\n" "$DIR" "[does not exist on this system]"
    fi

done

echo ""
echo "--------------------------------------------------------"
echo "  Python Configuration Directory Check                  "
echo "--------------------------------------------------------"
echo ""

# --- Check Python-specific directories ---
# Python stores its configuration and libraries in version-specific paths
PYTHON_VERSION=$(python3 -c "import sys; print(f'{sys.version_info.major}.{sys.version_info.minor}')" 2>/dev/null)

# Array of Python-related directories to check
PYTHON_DIRS=(
    "/usr/lib/python3"
    "/usr/lib/python${PYTHON_VERSION}"
    "/usr/local/lib/python${PYTHON_VERSION}"
    "/etc/python3"
    "/usr/bin/python3"
)

for PDIR in "${PYTHON_DIRS[@]}"; do
    # Check for both files and directories
    if [ -e "$PDIR" ]; then
        # Get permissions and owner for the Python path
        PPERMS=$(ls -ld "$PDIR" | awk '{print $1, $3":"$4}')
        PSIZE=$(du -sh "$PDIR" 2>/dev/null | cut -f1)
        printf "  %-40s %-20s %-8s\n" "$PDIR" "$PPERMS" "${PSIZE:-N/A}"
    else
        printf "  %-40s %s\n" "$PDIR" "[not found]"
    fi
done

echo ""
echo "  Security Note: Python runs as the invoking user."
echo "  System-wide site-packages require root to modify —"
echo "  a deliberate design that limits privilege escalation."
echo ""
echo "========================================================"
