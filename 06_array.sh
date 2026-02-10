#!/bin/bash

# Arrays
testArray=( 1 5 8 Hello Hii "What's up")
echo ${testArray[@]}
echo ${testArray[3]}

# Find the length of the array
echo ${#testArray[*]}


# updating array
testArray+=(10 Ronaldo 8 Kroos)

echo ${testArray[@]}


ps = nRZL0j90FIZWzzEB