#!/bin/bash
#the fifth :)
#Write a Bash script that prints all even numbers from 2 up to a given number.

read -p "Please enter a number:" NUMBER
for ((i=2;i<=$NUMBER;i+=2))
do
	echo "$i"
done
