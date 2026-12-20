#!/bin/bash
#2 today :)
#Write a Bash script that compares two numbers and prints the larger one or displays Equal if they are the same.
read -p " Please enter the first number:" NUMBER1
read -p " Please enter the second number:" NUMBER2
if [ "$NUMBER1" -gt "$NUMBER2" ]
then
	echo "$NUMBER1"
elif [ "$NUMBER2" -gt "$NUMBER1" ]
then
	echo "$NUMBER2"
else
	echo "Equal"
fi
