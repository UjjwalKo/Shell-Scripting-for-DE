#!/bin/bash

echo "This script delete files which are older than 30 days"

# path = doller 1 mean first argument will be passing with our script like ./deletelog.sh /ecommmerce/log
path="$1"
echo $path
find $path -mtime +30 -delete
if [[ $? -eq 0 ]];
then
    echo "Files are successfully deleted"
else
    echo "Deletion is not successful"
fi 