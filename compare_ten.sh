#!/bin/bash
#Die erste Aufgabe meines Lehrers :)
#Write a Bash script that validates numeric input and compares the entered number with 10.
read -p "Please enter a number:" NUMBER
while ! [[ "$NUMBER" =~ ^[0-9]+$ ]]
do
	read -p " Please enter a number!:" NUMBER
done
if [ "$NUMBER" -eq 10 ]
then
	echo "Equal"
elif [ "$NUMBER" -gt 10 ]
then
	echo "Larger"
else
	echo "Smaller"
fi
