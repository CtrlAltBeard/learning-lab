#!/bin/bash

# Run ClamAV scan and save results to a temporary file
# Usage: ./clamav_scan.sh [directory-to-scan]  (defaults to your home folder)
SCAN_LOG="/tmp/clamav-scan-$(date +%s).log"
SCAN_TARGET="${1:-$HOME}"
/usr/bin/clamscan -r --quiet --log="$SCAN_LOG" "$SCAN_TARGET"

# Check if any infections were found
if grep -q "FOUND" "$SCAN_LOG"; then
    # Send desktop notification
    notify-send --urgency=critical "ClamAV Alert!" "Malware detected! Check $SCAN_LOG"
    # Optional: Play a sound (requires libcanberra)
    paplay /usr/share/sounds/freedesktop/stereo/alarm-clock-elapsed.oga 2>/dev/null || true
fi

find /tmp -name "clamav-scan-*.log" -mtime +7 -delete
