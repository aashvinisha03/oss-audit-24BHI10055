#!/bin/bash
# ============================================================
# Script 1: System Identity Report
# Author: Aashvi NIsha |Reg No.: 24BHI10055
# Course: Open Source Software
# Description: Displays a welcome screen with Linux system info
#              and notes the open-source license of the OS.
# ============================================================

# --- Variables ---
STUDENT_NAME="Aashvi Nisha"
REG_NO="24BHI10055"
SOFTWARE_CHOICE="Python"

# Gather system information using command substitution $()
KERNEL=$(uname -r)                          # Linux kernel version
DISTRO=$(cat /etc/os-release | grep "^PRETTY_NAME" | cut -d= -f2 | tr -d '"')  # Distro name
USER_NAME=$(whoami)                         # Current logged-in user
HOME_DIR=$HOME                              # Home directory of current user
UPTIME=$(uptime -p)                         # Human-readable uptime
CURRENT_DATE=$(date '+%A, %d %B %Y')        # Formatted date
CURRENT_TIME=$(date '+%H:%M:%S')            # Current time

# --- Display Header ---
echo "========================================================"
echo "        Open Source Audit — System Identity Report      "
echo "========================================================"
echo ""

# --- Student Info ---
echo "  Student  : $STUDENT_NAME"
echo "  Software : $SOFTWARE_CHOICE (License: PSF License)"
echo ""

# --- System Info ---
echo "  Distribution : $DISTRO"
echo "  Kernel       : $KERNEL"
echo "  User         : $USER_NAME"
echo "  Home Dir     : $HOME_DIR"
echo "  Uptime       : $UPTIME"
echo "  Date         : $CURRENT_DATE"
echo "  Time         : $CURRENT_TIME"
echo ""

# --- License Message ---
# The Linux OS running this script is itself open-source (GPL v2/v3)
echo "--------------------------------------------------------"
echo "  This system runs Linux, licensed under the GNU GPL."
echo "  Python (our audited software) is licensed under the"
echo "  Python Software Foundation (PSF) License — a"
echo "  permissive free software license compatible with GPL."
echo "--------------------------------------------------------"
echo ""
echo "  'Freedom is not just a feature. It is the foundation.'"
echo ""
echo "========================================================"
