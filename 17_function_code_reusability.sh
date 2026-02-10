#!/bin/bash

backup_file() {
	cp "$1" "$1.bak"
	echo "Backup of $1 created as $1.bak"
}
backup_file "data.txt"