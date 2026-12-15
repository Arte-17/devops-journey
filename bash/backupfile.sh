#!/bin/bash
# guard: stop if the file isn't there
if [ ! -f "$1" ]; then
    echo "Error: $1 not found"
    exit 1
fi
# gather: build the backup name with today's date
backup="$1.bak_$(date +%F)"
# do + report: copy it, say where it went
cp "$1" "$backup"
echo "Backed up $1 to $backup"

