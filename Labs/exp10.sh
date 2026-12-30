#!/bin/bash
mkdir -p data backup restore
echo "Notes on OS" > data/notes.txt
echo "Marks list" > data/marks.txt
file=backup/data_$(date +%Y%m%d_%H%M%S).tar.gz
tar -czf $file data
echo "Backup created: $file"
rm -r data
echo "Original folder deleted"
tar -xzf $file -C restore
echo "Recovered files:"
ls restore/data
