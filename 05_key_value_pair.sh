#!/bin/bash

declare -A myArray
myArray=( [name]=Ujjwal [age]=22 [city]=Kathmandu )

echo "Name is ${myArray[name]}"

echo "Age is ${myArray[age]}"
