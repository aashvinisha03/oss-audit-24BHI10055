#!/bin/bash
# ============================================================
# Script 4: Log File Analyzer
# Author: Aashvi Nisha | Reg. No: 24BHI10055
# Course: Open Source Software
# Description: Reads a log file line by line, counts keyword
#              occurrences, shows matching lines, and retries
#              if the file is empty.
# Usage: ./script4_log_analyzer.sh <logfile> [keyword]
# Example: ./script4_log_analyzer.sh /var/log/syslog error
# ============================================================

# --- Command-line arguments ---
# $1 is the first argument: the log file path
LOGFILE=$1

# $2 is the optional second argument: keyword to search
# If not provided, default to "error" using parameter expansion
KEYWORD=${2:-"error"}

# Counter variable to track keyword matches
COUNT=0

echo "========================================================"
echo "         Log File Analyzer                              "
echo "========================================================"
echo ""

# --- Validate: ensure a log file argument was passed ---
if [ -z "$LOGFILE" ]; then
    echo "  Usage: $0 <logfile> [keyword]"
    echo "  Example: $0 /var/log/syslog error"
    echo ""
    exit 1
fi

# --- Validate: check if the file exists ---
if [ ! -f "$LOGFILE" ]; then
    echo "  Error: File '$LOGFILE' not found."
    echo ""

    # Suggest common log file locations to the user
    echo "  Common log files to try:"
    echo "    /var/log/syslog       (Debian/Ubuntu)"
    echo "    /var/log/messages     (RHEL/CentOS/Fedora)"
    echo "    /var/log/auth.log     (Authentication events)"
    echo "    /var/log/kern.log     (Kernel messages)"
    echo ""
    exit 1
fi

echo "  Log File : $LOGFILE"
echo "  Keyword  : '$KEYWORD' (case-insensitive)"
echo ""

# --- Do-while style retry if the file is empty ---
# Bash doesn't have a native do-while, so we simulate it with
# a while loop that checks the condition at the bottom using 'break'
ATTEMPT=1
MAX_ATTEMPTS=3

while true; do
    # Check if the file has any content (size > 0)
    if [ -s "$LOGFILE" ]; then
        # File has content — break out and proceed
        break
    else
        # File is empty — warn and retry up to MAX_ATTEMPTS times
        echo "  Warning: '$LOGFILE' appears to be empty (attempt $ATTEMPT of $MAX_ATTEMPTS)."

        if [ "$ATTEMPT" -ge "$MAX_ATTEMPTS" ]; then
            echo "  Max retries reached. File is empty. Exiting."
            echo ""
            exit 1
        fi

        # Wait 2 seconds before retrying (useful for actively-written logs)
        sleep 2
        ATTEMPT=$((ATTEMPT + 1))
    fi
done

# --- Main: while-read loop — read the log file line by line ---
# IFS= preserves leading/trailing whitespace in each line
# -r prevents backslash interpretation
while IFS= read -r LINE; do

    # Check if this line contains our keyword (case-insensitive with -i flag)
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        # Increment our counter variable
        COUNT=$((COUNT + 1))
    fi

done < "$LOGFILE"   # Redirect the file into the while loop

# --- Summary Output ---
echo "  Total lines scanned : $(wc -l < "$LOGFILE")"
echo "  Keyword matches     : $COUNT occurrences of '$KEYWORD'"
echo ""

# --- Show last 5 matching lines using tail and grep ---
echo "--------------------------------------------------------"
echo "  Last 5 lines matching '$KEYWORD':"
echo "--------------------------------------------------------"
echo ""

# grep -i = case-insensitive, then pipe to tail for last 5 matches
MATCHES=$(grep -i "$KEYWORD" "$LOGFILE" | tail -5)

if [ -n "$MATCHES" ]; then
    # Print each matching line with indentation
    echo "$MATCHES" | while IFS= read -r MATCH_LINE; do
        echo "  >> $MATCH_LINE"
    done
else
    echo "  No matching lines found."
fi

echo ""
echo "========================================================"
echo "  Scan complete. Found $COUNT match(es) for '$KEYWORD'."
echo "========================================================"
