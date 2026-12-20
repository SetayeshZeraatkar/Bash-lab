#!/bin/bash
#Start :)
#Write a Bash script that classifies a number as Large, Medium, or Small based on its value
read -p "Please enter a number:" NUMBER
if [ "$NUMBER" -gt 100 ]
then 
        echo "Large"
elif [ "$NUMBER" -gt 50 -a "$NUMBER" -le 100 ]
then    
        echo "Medium"
else    
        echo "Small"
fi  
