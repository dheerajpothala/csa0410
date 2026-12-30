#!/bin/bash
a=20
b=6
echo "a = $a, b = $b"
echo "Addition       : $((a + b))"
echo "Subtraction    : $((a - b))"
echo "Multiplication : $((a * b))"
echo "Division       : $((a / b))"
echo "Modulus        : $((a % b))"
echo "Power (a^2)    : $((a ** 2))"
echo "a > b          : $((a > b))"
echo "a == b         : $((a == b))"
echo "Logical AND    : $((a > 0 && b > 0))"
echo "(a+b)*(a-b)    : $(( (a + b) * (a - b) ))"
