#!/bin/bash

multiply() {
	local result=$(( $1 * $2 ))
	echo $result
}
result=$(multiply 9 9)
echo "Result: $result"
