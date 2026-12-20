#!/bin/bash
#write a program that reads ,pings one bye one from within a file containing the list of destination IPS,and saves the result in a log file
# on the same day with the hostname of the machine.
INPUT="$HOME/bash-scripting-practice/ip-list.txt"
OUTPUT="$HOME/bash-scripting-practice/output.txt"
while read IP
do
	ping -c 1 "$IP" > /dev/null 2>&1
	if [ $? -eq 0 ]
	then
		echo "$IP is pingable" | tee -a "$OUTPUT"
	else
		echo "$IP is Not pingable" | tee -a "$OUTPUT"
	fi
done < "$INPUT"



