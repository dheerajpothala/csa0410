#!/bin/bash
printf "banana\napple\ncherry\napple\n" > fruits.txt
echo "Output redirection (>):"
cat fruits.txt
echo "mango" >> fruits.txt
echo -e "\nAfter append (>>), line count using input redirection (<):"
wc -l < fruits.txt
echo -e "\nPipeline: sort | uniq -c"
sort fruits.txt | uniq -c
echo -e "\nError redirection (2>):"
ls missing.txt 2> error.txt
cat error.txt
