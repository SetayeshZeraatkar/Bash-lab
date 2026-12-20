#!/bin/bash
#This is my first exercise :)
#Write a Bash script that checks whether an entered number is positive, negative, or zero.
read -p "Please enter a number:" MYNUMBER

if [ "$MYNUMBER" -eq 0 ]
then
	echo "It's Zero"
elif [ "$MYNUMBER" -lt 0 ]
then
        echo "It's Negative"
else
	echo "It's Positive"
fi

