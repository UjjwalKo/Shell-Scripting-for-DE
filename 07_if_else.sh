#!/bin/bash

read -p "Enter your age: " age

if [[ $age -ge 50 ]]
then
	echo "You are old enough"
elif [[ $age -ge 20 ]]
then 
	echo "Thik Thak"
else 
	echo "Baccha"
fi
