#!/bin/bash
#Mach weiter :)
#Write a Bash script that prints the multiplication table of a given number from 1 to 10.
read -p "Please enter a number:" NUMBER
for ((i=1; i<=10 ; i++ ))
do
	RESULT=$((NUMBER * $i))
	echo "$RESULT = $NUMBER * $i"
done
