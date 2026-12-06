#!/bin/bash
# Weekly zone journal (Mac version of weekly.bat): saves last week's 2h zones and checks all earlier ones.
# Double-click every Saturday (no auto-schedule on the Mac: macOS blocks background jobs in Documents).
# Output is appended to journal.log in this folder.
cd "$(dirname "$0")" || exit 1
if [ ! -x ".venv/bin/python" ]; then
    echo "Python environment missing - run start.command once first." >> journal.log
    exit 1
fi
echo "=== $(date '+%Y-%m-%d %H:%M') ===" >> journal.log
.venv/bin/python -m app.journal >> journal.log 2>&1
