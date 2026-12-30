#!/bin/bash
read -p "Enter a number: " n
if [ $n -gt 0 ]; then
    echo "$n is positive"
elif [ $n -lt 0 ]; then
    echo "$n is negative"
else
    echo "Number is zero"
fi
if [ $((n % 2)) -eq 0 ]; then
    echo "$n is even"
else
    echo "$n is odd"
fi
read -p "Enter marks: " m
case $((m / 10)) in
    10|9) echo "Grade A+" ;;
    8) echo "Grade A" ;;
    7) echo "Grade B" ;;
    6) echo "Grade C" ;;
    5) echo "Grade D" ;;
    *) echo "Fail" ;;
esac
