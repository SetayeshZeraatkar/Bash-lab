#!/bin/bash
#write a program that hs the ip of the server and its user/pass infront of the script name and if it is pingable, sends its /etc/passwd file to /home/user path of that 
#server,otherweise a message displayed that the server is not accessible :
#Die dritte Aufgabe meines Lehrers :)
read -p "Please enter your ip:" IP
read -p "Please enter your user:" USER
read -s -p "Please enter your password:" PASSWD
printf '\n'
ping -c 1 "$IP" > /dev/null 2>&1 
if [ $? -eq 0 ]
then
	echo "Server is pingable!"
	echo "Starting to copy your file"
	sshpass -p $PASSWD scp /etc/passwd $USER@$IP:/home/$USER >/dev/null 2>&1
	if [ $? -eq 0 ]
	then
		echo "Successful!"
	else
		echo "The file couldn't be sent!"
	fi
else
	echo "Server is not pingable!"
	exit 1;
fi
#Ich bin mit meinem Code sehr zufrieden :)))
