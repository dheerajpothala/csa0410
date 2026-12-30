#!/bin/bash
cat > app.log <<LOG
2026-12-30 10:00:01 INFO Server started
2026-12-30 10:02:15 WARNING Disk usage 85%
2026-12-30 10:05:40 ERROR Database connection failed
2026-12-30 10:06:02 INFO Retrying connection
2026-12-30 10:07:30 ERROR Database connection failed
2026-12-30 10:09:12 ERROR File not found
LOG
echo "Total lines : $(wc -l < app.log)"
echo "INFO        : $(grep -c INFO app.log)"
echo "WARNING     : $(grep -c WARNING app.log)"
echo "ERROR       : $(grep -c ERROR app.log)"
echo -e "\nError entries:"
grep ERROR app.log
echo -e "\nMost frequent errors:"
grep ERROR app.log | cut -d' ' -f4- | sort | uniq -c | sort -nr
