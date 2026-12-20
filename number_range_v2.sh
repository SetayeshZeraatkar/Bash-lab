#!/bin/bash
#NOSKHE 2 :)
#Write a Bash script that prints all numbers between two given numbers.
read -p "Please enter the first number:" NUMBER1
read -p " Please enter the second number:" NUMBER2
if [ "$NUMBER1" -le "$NUMBER2" ]
then
	for ((i=NUMBER1; i<=NUMBER2; i++))
	do
		echo "$i"
	done
else 
	for ((i=NUMBER1; i>=NUMBER2; i--))
	do
		echo "$i"
	done
fi

