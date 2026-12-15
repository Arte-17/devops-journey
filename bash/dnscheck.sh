#!/bin/bash
# guard: stop if no domain was given
if [ $# -eq 0 ]; then
    echo "Usage: dnscheck.sh DOMAIN"
    exit 1
fi
# gather: look up the IP, keep one line
ip=$(dig +short "$1" | tail -n 1)
# decide + report: empty = it didn't resolve
if [ -z "$ip" ]; then
    echo "$1: DOES NOT RESOLVE"
else
    echo "$1: RESOLVES to $ip"
fi                    
