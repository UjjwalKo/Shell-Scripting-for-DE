#!/bin/bash

echo "---status check docker services---"

status="`systemctl status docker|awk 'NR==3 {print}'|cut -d ':' -f 2|cut -d '(' -f 1`"
echo $status
if [ $status = "active" ];
then
	echo "service is running....."
else
	echo "service is not running"
	systemctl start docker
fi