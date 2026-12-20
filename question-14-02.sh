#!/bin/bash
#Die zweite Aufgabe meines Lehrers :)
for ((i=1; i<=20; i++))
do
       read -p "Please enter a number:" NUMBER
       if [ "$i" -eq 1 ]
       then
               MIN=$NUMBER
               MAX=$NUMBER
	       SUM=0
       fi
       if [ "$NUMBER" -gt "$MAX" ]
       then
               MAX=$NUMBER
       elif [ "$NUMBER" -le "$MIN" ]
       then
               MIN=$NUMBER
       fi
       SUM=$(($NUMBER+$SUM))
       done
       echo "Maximum= $MAX"
       echo "Minimum= $MIN"
       echo "Sum= $SUM"
       echo "Avrage= `echo "scale=3;$SUM/20" | bc`"
