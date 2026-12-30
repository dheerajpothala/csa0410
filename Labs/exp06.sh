#!/bin/bash
echo "Hello" > demo.txt
chmod 644 demo.txt
echo "Initial:"
ls -l demo.txt
chmod u+x demo.txt
echo "After chmod u+x:"
ls -l demo.txt
chmod 600 demo.txt
echo "After chmod 600:"
ls -l demo.txt
chown nobody:nogroup demo.txt
echo "After chown nobody:nogroup:"
ls -l demo.txt
rm demo.txt
