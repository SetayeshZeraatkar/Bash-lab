#!/bin/bash
#the fourth :)
#Write a Bash script that accepts a name and age as command-line arguments and displays them
if [ -z $1 -o -z $2 ]
then
	echo "Error"
	exit 1
else
	echo "Your name is $1"
	echo "Your age is $2"
fi


