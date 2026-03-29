#!/bin/bash
# ============================================================
# Script 2: FOSS Package Inspector
# Author: Aashvi Nisha | Reg.No.:24BHI10055
# Course: Open Source Software
# Description: Checks if Python (and related packages) are
#              installed, shows version/license info, and
#              uses a case statement for philosophy notes.
# ============================================================

# Package to inspect — our chosen open-source software
PACKAGE="python3"

echo "========================================================"
echo "         FOSS Package Inspector — Python Audit          "
echo "========================================================"
echo ""

# --- Check if Python is installed using if-then-else ---
# We try 'python3 --version' and suppress errors with &>/dev/null
if command -v python3 &>/dev/null; then
    echo "  [OK] $PACKAGE is installed on this system."
    echo ""

    # Get version details using command substitution
    VERSION=$(python3 --version 2>&1)
    LOCATION=$(which python3)

    echo "  Version  : $VERSION"
    echo "  Location : $LOCATION"
    echo ""

    # Try to get package manager info (works on Debian/Ubuntu)
    if dpkg -l python3 &>/dev/null 2>&1; then
        echo "  Package Manager Info (dpkg):"
        dpkg -l python3 | grep "^ii" | awk '{print "  Name: "$2"  Version: "$3}'
    # Try RPM-based systems (RHEL, Fedora, CentOS)
    elif rpm -q python3 &>/dev/null 2>&1; then
        echo "  Package Manager Info (rpm):"
        rpm -qi python3 | grep -E 'Version|License|Summary' | sed 's/^/  /'
    else
        echo "  (Package manager info unavailable — may be a custom install)"
    fi

else
    # Python is not installed — guide the user to install it
    echo "  [NOT FOUND] $PACKAGE is NOT installed on this system."
    echo ""
    echo "  To install Python on your system, run:"
    echo "    Debian/Ubuntu : sudo apt install python3"
    echo "    RHEL/Fedora   : sudo dnf install python3"
    echo "    Arch          : sudo pacman -S python"
fi

echo ""
echo "--------------------------------------------------------"
echo "  Open Source Philosophy Notes (case statement)"
echo "--------------------------------------------------------"
echo ""

# --- Case statement: philosophy note for each known package ---
# This demonstrates matching a variable against multiple patterns
case $PACKAGE in
    python3|python)
        echo "  Python: Born from community, guided by a BDFL (Benevolent"
        echo "  Dictator For Life), now steered by an elected Steering Council."
        echo "  Its PSF License lets anyone use, modify, and distribute freely."
        ;;
    httpd|apache2)
        echo "  Apache: The web server that built the open internet — powering"
        echo "  nearly 30% of all websites through community collaboration."
        ;;
    mysql|mariadb)
        echo "  MySQL: Open source at the heart of millions of apps, a dual-license"
        echo "  model that changed how companies think about FOSS business."
        ;;
    git)
        echo "  Git: Linus Torvalds built this when proprietary version control"
        echo "  failed him — now the backbone of all modern software development."
        ;;
    vlc)
        echo "  VLC: Built by students in Paris to stream video over their campus"
        echo "  network — now the world's most universal media player."
        ;;
    firefox)
        echo "  Firefox: A nonprofit's fight for an open web in a world of"
        echo "  corporate browsers — proving community can compete at scale."
        ;;
    *)
        # Default case if package name doesn't match known entries
        echo "  '$PACKAGE': An open-source tool contributing to the commons."
        echo "  Every free software project adds to humanity's shared knowledge."
        ;;
esac

echo ""
echo "========================================================"
