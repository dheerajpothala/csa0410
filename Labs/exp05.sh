#!/bin/bash
factorial() {
    f=1
    for ((i = 1; i <= $1; i++)); do
        f=$((f * i))
    done
    echo "Factorial of $1 = $f"
}
table() {
    i=1
    while [ $i -le 5 ]; do
        echo "$1 x $i = $(($1 * i))"
        i=$((i + 1))
    done
}
countdown() {
    n=$1
    until [ $n -eq 0 ]; do
        echo -n "$n "
        n=$((n - 1))
    done
    echo
}
factorial 5
table 7
countdown 5
