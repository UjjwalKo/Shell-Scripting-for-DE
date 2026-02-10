#!/bin/bash

echo "Finding 10 biggest file in the file system."

path="$1"
du -ah $path | sort -hr | head -n 5 > /filesize.txt
echo "This is the list of big files in the file system $path"
cat /filesize.txt