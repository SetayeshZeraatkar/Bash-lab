#!/bin/bash
#the third :)
#Write a Bash script that divides two numbers and displays the result with two decimal places. Handle division by zero.
read -p "Please enter the first number:" NUMBER1
read -p "Please enter the second number:" NUMBER2
if [ "$NUMBER2" -eq 0 ]
then
	echo "1"
else
        DIVISION=`echo "scale=2;$NUMBER1/$NUMBER2" | bc`
        echo "Division is $DIVISION"
fi

