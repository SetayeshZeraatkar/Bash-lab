#!/bin/bash
#Die zweite Aufgabe meines Lehrers :)
#Write a Bash script that reads 20 numbers and finds the maximum and minimum values
for ((i=1; i<=20; i++))
do
       read -p "Please enter a number:" NUMBER
       if [ "$i" -eq 1 ]
       then
	       MIN=$NUMBER
	       MAX=$NUMBER
       fi
       if [ "$NUMBER" -gt "$MAX" ]
       then
	       MAX=$NUMBER
       elif [ "$NUMBER" -le "$MIN" ]
       then
	       MIN=$NUMBER
       fi
done
       echo "Maximum= $MAX"
       echo "Minimum= $MIN"


