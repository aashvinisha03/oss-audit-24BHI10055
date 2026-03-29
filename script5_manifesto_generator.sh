#!/bin/bash
# ============================================================
# Script 5: Open Source Manifesto Generator
# Author: Aashvi Nisha | Reg. No.: 24BHI10055 
# Course: Open Source Software
# Description: Asks the user three questions interactively,
#              then generates a personalised open source
#              philosophy statement and saves it to a .txt file.
# ============================================================

# --- Alias concept (demonstrated via comment) ---
# In a real shell session, you might define:
#   alias mymanifesto='bash script5_manifesto_generator.sh'
# This lets you run the script with a short custom command.
# Aliases make frequently-used commands easier to remember.

# --- Get current date for the manifesto timestamp ---
DATE=$(date '+%d %B %Y')

# Output file name includes the current username for personalisation
OUTPUT="manifesto_$(whoami).txt"

echo "========================================================"
echo "      Open Source Manifesto Generator — Python Audit    "
echo "========================================================"
echo ""
echo "  Answer three questions to generate your personal"
echo "  open source philosophy statement."
echo ""
echo "--------------------------------------------------------"

# --- Interactive input using 'read' ---
# -p flag shows a prompt inline before waiting for input

# Question 1: A tool they use every day
read -p "  1. Name one open-source tool you use every day: " TOOL

# Question 2: What freedom means to them
read -p "  2. In one word, what does 'freedom' mean to you? " FREEDOM

# Question 3: Something they would build and share
read -p "  3. Name one thing you would build and share freely: " BUILD

echo ""
echo "--------------------------------------------------------"

# --- Validate inputs: ensure none are empty ---
if [ -z "$TOOL" ] || [ -z "$FREEDOM" ] || [ -z "$BUILD" ]; then
    echo "  Error: All three answers are required. Please re-run the script."
    exit 1
fi

# --- String concatenation to build the manifesto ---
# We use heredoc (<<) style with echo and >> to write to the file
# '>' creates/overwrites the file; '>>' appends to it

# Write the manifesto header to the file (> creates or overwrites)
echo "========================================================" > "$OUTPUT"
echo "         MY OPEN SOURCE MANIFESTO                      " >> "$OUTPUT"
echo "  Generated on: $DATE" >> "$OUTPUT"
echo "  By: $(whoami)" >> "$OUTPUT"
echo "========================================================" >> "$OUTPUT"
echo "" >> "$OUTPUT"

# Write the personalised philosophy paragraph using concatenation
# Each variable ($TOOL, $FREEDOM, $BUILD) is substituted into the string
echo "  Every day, I rely on $TOOL — a piece of software that" >> "$OUTPUT"
echo "  someone built and chose to give away freely. That act of" >> "$OUTPUT"
echo "  generosity is not weakness; it is a philosophy. To me," >> "$OUTPUT"
echo "  freedom means $FREEDOM — and open source is one of the" >> "$OUTPUT"
echo "  truest expressions of that word in the digital age." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "  Inspired by projects like Python, whose PSF License has" >> "$OUTPUT"
echo "  empowered millions of developers worldwide, I commit to" >> "$OUTPUT"
echo "  contributing back to the commons. One day, I will build" >> "$OUTPUT"
echo "  $BUILD — and I will share it openly, because the software" >> "$OUTPUT"
echo "  I depend on today was built by someone who made that same" >> "$OUTPUT"
echo "  choice before me." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "  We do not stand on the shoulders of giants by accident." >> "$OUTPUT"
echo "  We stand there because those giants chose to let us." >> "$OUTPUT"
echo "" >> "$OUTPUT"

# Write the closing section
echo "--------------------------------------------------------" >> "$OUTPUT"
echo "  Software audited : Python (PSF License)" >> "$OUTPUT"
echo "  Course           : Open Source Software (OSS NGMC)" >> "$OUTPUT"
echo "  Date             : $DATE" >> "$OUTPUT"
echo "========================================================" >> "$OUTPUT"

echo ""
echo "  Manifesto saved to: $OUTPUT"
echo ""
echo "========================================================"
echo "  Here is your manifesto:"
echo "========================================================"
echo ""

# Display the generated file to the user using cat
cat "$OUTPUT"
