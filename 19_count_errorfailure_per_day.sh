#!/bin/bash

grep "ERROR" app.log | awk '{print $1} | sort | uniq -c