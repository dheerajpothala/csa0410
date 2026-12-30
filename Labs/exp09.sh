#!/bin/bash
for i in 1 2 3; do
    cpu=$(vmstat 1 2 | awk 'END {print 100 - $15}')
    mem=$(free | awk '/^Mem:/ {printf "%.1f", ($2 - $7) * 100 / $2}')
    echo "$(date +%T)  CPU: $cpu%  Memory: $mem%"
    sleep 1
done
echo
echo "Top 3 CPU processes:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4
