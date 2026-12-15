#!/bin/bash
# guard: stop if the file isn't there
if [ ! -f "$1" ]; then
    echo "Error: $1 not found"
    exit 1
fi
# gather: count the lines, just the number
lines=$(wc -l < "$1")
# decide + report: over 100 is BIG
if [ $lines -gt 100 ]; then
    echo "$1: BIG ($lines lines)"
else
    echo "$1: small ($lines lines)"
fi

