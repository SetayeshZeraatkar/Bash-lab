#!/bin/bash
#write a program that reads ,pings one bye one from within a file containing the list of destination IPS,and saves the result in a log file
# on the same day with the hostname of the machine.
INPUT="$HOME/bash-scripting-practice/ip-list.txt"
OUTPUT="$HOME/bash-scripting-practice/output.txt"

LINE=`cat $INPUT | wc -l`
for ((i=1; i<=$LINE ;i++))
do
	IP=`cat $INPUT | head -$i | tail -1`
	ping -c 1 $IP > /dev/null 2>&1
	if [ $? -eq 0 ]
	then
		echo "$IP is pingable" | tee -a $OUTPUT
	else
		echo "$IP is NOT pingable" | tee -a $OUTPUT 
	fi
done


