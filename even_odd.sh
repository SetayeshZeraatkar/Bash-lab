#!/bin/bash
#I can do it :)
#Write a Bash script that checks whether a given number is even or odd.
read -p "Please enter a nubmer:" NUMBER

if [ "$[$NUMBER % 2]" -eq  0 ]
then
	echo "The number is even"
else
	echo "The number is odd"
fi

