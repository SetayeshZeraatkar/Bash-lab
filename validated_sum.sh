#!/bin/bash
#My last ecercise
#Write a Bash script that validates a positive number, prints all numbers from 1 to that number, and calculates their total sum. Save the output to a file
read -p "Please enter your number:" NUMBER
SUM=0
while ! [[ "$NUMBER" =~ ^[0-9]+$ ]] || [ "$NUMBER" -le 0 ] 2>/dev/null
do
	read -p "Please enter a positive number!:" NUMBER
	if [[ "$NUMBER" =~ ^[0-9]+$ ]] && [ "$NUMBER" -gt 0 ]
	then
		break
	fi
done
for ((i=1; i<=$NUMBER; i++))
do
	echo "$i" | tee -a output12.txt

	SUM=$((SUM + i )) 
done
echo "Total sum is $SUM" | tee -a output12.txt



		
