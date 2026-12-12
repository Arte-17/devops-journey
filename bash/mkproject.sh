#!/bin/bash
# guard: need a name
if [ $# -eq 0 ]; then
    echo "Usage: mkproject.sh NAME"
    exit 1
fi
# guard: must not exist already
if [ -d "$1" ]; then
    echo "Error: $1 already exists"
    exit 1
fi
# do it: folders, then README with the date
mkdir -p "$1/scripts" "$1/logs"
echo "Project $1, created $(date +%F)" > "$1/README.md"
# report
echo "Created $1 with scripts, logs and README.md"
