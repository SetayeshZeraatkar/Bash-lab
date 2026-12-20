#!/bin/bash
#System Health Monitoring

echo "#######################################"
echo "          SYSTEM HEALTH CHECK          "
echo "#######################################"
echo
echo "##############CPU USAGE################"
top -bn1 | grep "Cpu(s)"

echo
echo"###############RAM USAGE################"
free -h

echo
echo "##############DISK USAGE###############"
df -h

echo
echo "#############STSTEM UPTIME#############"
uptime -p

echo
echo "############LOAD AVERAGE##############"
uptime

echo
echo "############RUNNING PROCESS###########"
ps -ef

echo
echo "############NETWORK STATUS############"
ip a

echo
echo "#############FAILD SERVICES###########"
systemctl --faild

echo
echo "############SYSTEM ERRORS#############"
journalctl -p err -n 10 --no-pager

echo
echo "######################################"
echo "          HEALTHCHECK DONE            "
echo "######################################"



