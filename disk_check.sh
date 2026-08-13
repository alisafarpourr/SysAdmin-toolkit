#!/bin/bash
THRESHOLD=80
DATE=$(date)

echo "================================"
echo "Disk check Report"
echo " $DATE"
echo "================================"
for Partition in $(df -h | grep '^/dev'| awk '{print $1}')
	do	USAGE=$(df -h "$Partition" | awk 'NR==2 {print $5}'  | tr -d '%')
	 echo "Partition : $Partition >> Usage: $USAGE"
	if [ " $USAGE" -ge "$THRESHOLD" ]
	then 	
		echo "Warning: Disk usage is HIGH Bro!"
	fi
done
echo "Check Complete."
