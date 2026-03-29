#!/bin/bash


#running for every 10 mins

while true; do
	#script to print 5 numbers using for loop with time
	for i in 1 2 3 4 5; do
		echo "Check number: $i at $(date)" >> system_health.log
	done
	echo "hey hi my name is sairam!" >> system_health.log

	echo "my system has $(free -h | grep Mem | awk '{print $2}') Ram" >> system_health.log

	echo "Disk Space available: $(df -h | grep /dev/sda6 | awk '{print $4}')" >> system_health.log

	echo "CPU info: $(uname -p)" >> system_health.log

	echo "User info: $(whoami)" >> system_health.log

	echo "Current Directory: $(pwd)" >> system_health.log

	echo "changing permissions to present script: $(chmod 744 script1.sh) restricted the current file that only user can run the script" >> system_health.log

	#script for getting alert on disk utilization
	DISK_USED=$(df / | grep / | awk  '{print $5}' | tr -d '%' )

	if [ $DISK_USED -gt 80 ]; then
	echo "Warning its high usage" >> system_health.log
	else
	echo "Disk usage is ok : ${DISK_USED}%" >> system_health.log
	fi

	#script to checck ram usage

	#this script is used for creating an alert if ram usage is 80 then this will warn us

	RAM_MAX=$( free | grep Mem | awk '{print $2}' | tr -d "Gi");
	RAM_MIN=$( free | grep Mem | awk '{print $3}' | tr -d "Gi");
	RAM_PERCENT=$(($RAM_MIN*100/$RAM_MAX))
	if [ $RAM_PERCENT -gt 80 ]; then
	echo "Alert! total ram is utilizing: ${RAM_PERCENT}%" >> system_health.log
	else
	echo "Ram utilization is ok : ${RAM_PERCENT}%" >> system_health.log
	fi

	echo "---checking for every 10 mins" >> system_health.log
	sleep 600
done
