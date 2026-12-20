#!/bin/bash
#It's 2:33 am :)
#Write a Bash script that calculates the factorial of a given number using a for loop
FACT=1
read -p "Please enter a number:" NUMBER
for ((i=1; i<=NUMBER; i++))
do
	FACT=$[$FACT * $i]
done
echo "Factorial = $FACT"


