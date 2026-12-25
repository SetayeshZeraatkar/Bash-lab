#!/bin/bash
#bash fo sshuttle connection :) 

##################################################################################################################################################
while true
do
	read -p "Please enter your username:" USER
        if [ -z "$USER" ]
	then
		echo "I asked What you USER ist!"
		continue
        else
		if [[ ! "$USER" =~ ^[a-zA-Z0-9_-]+$ ]]
		then
			echo "A number, really?!"
			continue
		fi
	fi
	break
done
echo "Your username is:$USER"
##################################################################################################################################################
while true
do
	read -p "Please enter your VPC IP address:" VPC
	while [ -z "$VPC" ]
	do
		echo "You don't know What is your VPC IP?"
		read -p "Please enter your VPC IP:" VPC
	done
	  if [[ ! "$VPC" =~ ^((25[0-5]|2[0-4][0-9]|1?[0-9]?[0-9])\.){3}(25[0-5]|2[0-4][0-9]|1?[0-9]?[0-9])$ ]]
	  then
		echo "For your information:An IP consist of 4 separated by dots and made up of numbers, ENGINEER!"
		read -p "Please enter your IP!" VPC
		continue
	  fi
	oct1=`echo "$VPC" | cut -d "." -f 1`
	oct2=`echo "$VPC" | cut -d "." -f 2`
	oct3=`echo "$VPC" | cut -d "." -f 3`
	oct4=`echo "$VPC" | cut -d "." -f 4`
	if [ "$oct1" -gt 255 ] ||[ "$oct2" -gt 255 ] ||[ "$oct3" -gt 255 ] ||[ "$oct4" -gt 255 ]
	then
		echo "How were you able to do that with an IP!Do we even have octed greater then 255?!"
		read -p " Please enter your VPC ip!" VPC
	fi
	break
done
echo "Your VPC IP is:$VPC"

#################################################################################################################################################
while true
do
	read -p "Please enter your SSH port:" PORT
	while [ -z "$PORT" ]
	do
		echo "The default port is 22,but if you changed it,enter your own port!"
		read -p "Please enter your SSH port:" PORT
	done
	while [[ ! "$PORT" =~ ^[0-9]+$ ]] || (( PORT < 1 || PORT > 65535 ))
	do
		echo "For your information:SSH port is a numbers, ENGINEER!"
		read -p "Please enter your SSH port!" PORT
	done
	break
done
echo "Your SSH port is:$PORT"
##################################################################################################################################################
while true
do
	read -p "Please enter your Host IP address:" HOST
	while [ -z "$HOST" ]
	do
	       	echo "You don't know What is your HOST IP?"
		read -p "Please enter your Host IP:" HOST
       	done
	  if [[ ! "$HOST" =~ ^((25[0-5]|2[0-4][0-9]|1?[0-9]?[0-9])\.){3}(25[0-5]|2[0-4][0-9]|1?[0-9]?[0-9])$ ]]
	  then
		echo "For your information:An IP consist of 4 separated by dots and made up of numbers, ENGINEER!"
		read -p "Please enter your Host IP!" HOST
	  fi
	oct1=`echo "$HOST" | cut -d "." -f 1`
	oct2=`echo "$HOST" | cut -d "." -f 2`
	oct3=`echo "$HOST" | cut -d "." -f 3`
	oct4=`echo "$HOST" | cut -d "." -f 4`
	if [ $oct1 -gt 255 ] || [ $oct2 -gt 255 ] || [ $oct3 -gt 255 ] || [ $oct4 -gt 255 ]
	then
		echo "How were you able to do that with an IP!Do we even have octed greater then 255?!"
		read -p " Please enter your VPC ip!" HOST
	fi
	break
done
echo "Your Host port is:$HOST"
################################################################################################################################################
(
        sshuttle --dns -r "$USER@$VPC:$PORT" 0/0 -x "$VPC" -x "$HOST" --no-latency </dev/null >sshuttle.log 2>&1 &
        pid=$!
        trap 'kill $pid 2>/dev/null; wait $pid; echo "Welcome to Iran"' EXIT
        trap 'exit' INT TERM

        state=down
        while kill -0 $pid 2>/dev/null
        do
                ip=$(curl -4 -s --max-time 5 https://api.ipify.org)
                if [ "$ip" = "$VPC" ]
                then
                        new=up
                else
                        new=down
                fi
                if [ "$new" != "$state" ]
                then
                        if [ "$new" = up ]
                        then
                                echo "You left Iran"
                        else
                                echo "VPN connection lost"
                        fi
                        state=$new
                fi
                sleep 5
        done

        tail -n 10 sshuttle.log
) &


