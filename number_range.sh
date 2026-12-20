#!/bin/bash
#Am Ende :)
#Write a Bash script that prints all numbers between two given numbers.
read -p " Please enter first number:"NUMBER1
read -p "Please enter the secondnumber:"NUMBER2
for ((i=NUMBER1; i<=NUMBER2; i++))
do
	echo $i
done

