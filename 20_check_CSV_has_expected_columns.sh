#!/bin/bash

awk -F',' '{print NF; exit}' fakefriends.csv